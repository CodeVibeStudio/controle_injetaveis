import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../i18n/translations.g.dart';
import '../../../services/subscription_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/soft_paywall_modal.dart';
import '../models/peptidedb_models.dart';
import '../services/peptidedb_assistente_service.dart';
import '../services/peptidedb_service.dart';
import '../widgets/peptidedb_banner.dart';

class PeptideDbAssistenteEcra extends StatefulWidget {
  final List<Composto> compostos;
  final List<Composto> compostosIniciais;
  final String? perguntaInicial;

  const PeptideDbAssistenteEcra({
    super.key,
    required this.compostos,
    this.compostosIniciais = const [],
    this.perguntaInicial,
  });

  @override
  State<PeptideDbAssistenteEcra> createState() =>
      _PeptideDbAssistenteEcraState();
}

class _PeptideDbAssistenteEcraState extends State<PeptideDbAssistenteEcra> {
  final _iaService = PeptideDbAssistenteService();
  final _dbService = PeptideDbService();

  final _perguntaCtrl = TextEditingController();
  final _buscaCtrl = TextEditingController();
  final List<Composto> _selecionados = [];

  String _busca = '';
  String _resposta = '';
  String? _erro;
  bool _carregando = false;

  @override
  void initState() {
    super.initState();
    if (widget.compostosIniciais.isNotEmpty) {
      _selecionados.addAll(widget.compostosIniciais.take(10));
    }
    if (widget.perguntaInicial != null && widget.perguntaInicial!.isNotEmpty) {
      _perguntaCtrl.text = widget.perguntaInicial!;
    }
  }

  @override
  void dispose() {
    _perguntaCtrl.dispose();
    _buscaCtrl.dispose();
    super.dispose();
  }

  String _normalizar(String s) {
    const comAcento = 'áàâãäéèêëíìîïóòôõöúùûüçñ';
    const semAcento = 'aaaaaeeeeiiiiooooouuuucn';
    var res = s.toLowerCase();
    for (int i = 0; i < comAcento.length; i++) {
      res = res.replaceAll(comAcento[i], semAcento[i]);
    }
    return res;
  }

  List<Composto> get _sugestoes {
    final q = _normalizar(_busca.trim());
    if (q.isEmpty) return [];
    return widget.compostos
        .where((c) => !_selecionados.any((s) => s.id == c.id))
        .where(
          (c) => _normalizar('${c.id} ${c.nome} ${c.sigla ?? ''}').contains(q),
        )
        .take(6)
        .toList();
  }

  Future<void> _enviarPergunta() async {
    final pergunta = _perguntaCtrl.text.trim();
    if (pergunta.length < 3 || _carregando) return;

    final sub = SubscriptionService.instance;
    if (!sub.canUseAi) {
      await showSoftPaywallModal(
        context,
        title: t.pro.features.aiAssistant,
        description: t.pro.subtitle,
        icon: Icons.auto_awesome_rounded,
      );
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() {
      _carregando = true;
      _resposta = '';
      _erro = null;
    });

    try {
      final stream = _iaService.consultarStream(
        pergunta: pergunta,
        compostoIds: _selecionados.map((c) => c.id).toList(),
      );

      await for (final chunk in stream) {
        if (!mounted) break;
        setState(() => _resposta += chunk);
      }

      if (_resposta.isNotEmpty) {
        await Supabase.instance.client.rpc('increment_ai_usage');
        final uid = Supabase.instance.client.auth.currentUser?.id;
        if (uid != null) {
          await sub.refreshFromSupabase(uid);
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _erro = e.toString().replaceFirst('Exception: ', ''));
      }
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  Future<void> _abrirModalReporte() async {
    final msgCtrl = TextEditingController();
    final enviar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          'Reportar Erro ou Sugestão',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: TextField(
          controller: msgCtrl,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Descreva o erro encontrado na resposta ou na base...',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('ENVIAR'),
          ),
        ],
      ),
    );

    if (enviar != true || msgCtrl.text.trim().isEmpty) return;

    try {
      await _dbService.enviarSugestaoCorrecao(
        compostoId: _selecionados.isNotEmpty ? _selecionados.first.id : null,
        mensagem: msgCtrl.text.trim(),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Reporte registrado com sucesso. Obrigado!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao enviar reporte: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  /// Renderizador leve de Markdown (**negrito** e ### títulos) sem dependências externas.
  Widget _buildTextoFormatado(String texto) {
    final spans = <TextSpan>[];
    final regex = RegExp(r'(\*\*[^*]+\*\*|^#{1,3}\s+.*$)', multiLine: true);
    int lastEnd = 0;

    for (final match in regex.allMatches(texto)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(text: texto.substring(lastEnd, match.start)));
      }
      final raw = match.group(0)!;
      if (raw.startsWith('**') && raw.endsWith('**')) {
        spans.add(
          TextSpan(
            text: raw.substring(2, raw.length - 2),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        );
      } else {
        spans.add(
          TextSpan(
            text: raw.replaceFirst(RegExp(r'^#{1,3}\s+'), ''),
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
              color: AppColors.primary,
            ),
          ),
        );
      }
      lastEnd = match.end;
    }

    if (lastEnd < texto.length) {
      spans.add(TextSpan(text: texto.substring(lastEnd)));
    }

    return SelectableText.rich(
      TextSpan(
        style: const TextStyle(
          fontSize: 13.5,
          color: AppColors.textSecondary,
          height: 1.5,
        ),
        children: spans,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sugestoes = _sugestoes;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Assistente Clínico IA',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const PeptideDbBanner(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextField(
                    controller: _buscaCtrl,
                    onChanged: (v) => setState(() => _busca = v),
                    decoration: const InputDecoration(
                      labelText: 'Filtrar compostos de contexto (opcional)',
                      hintText: 'Ex: BPC-157, Tirzepatida...',
                      prefixIcon: Icon(Icons.filter_list_rounded),
                      isDense: true,
                    ),
                  ),
                  if (sugestoes.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 6),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: sugestoes.map((c) {
                          return ListTile(
                            dense: true,
                            title: Text(
                              c.nome,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            trailing: const Icon(
                              Icons.add_circle_outline_rounded,
                              color: AppColors.primary,
                            ),
                            onTap: () {
                              setState(() {
                                if (_selecionados.length < 10) {
                                  _selecionados.add(c);
                                }
                                _busca = '';
                                _buscaCtrl.clear();
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  if (_selecionados.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: _selecionados.map((c) {
                        return InputChip(
                          label: Text(
                            c.nome,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                          backgroundColor: AppColors.surfaceHighlight,
                          side: const BorderSide(
                            color: AppColors.borderHighlight,
                          ),
                          deleteIconColor: AppColors.primary,
                          onDeleted: () => setState(
                            () =>
                                _selecionados.removeWhere((s) => s.id == c.id),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                  const SizedBox(height: 14),
                  TextField(
                    controller: _perguntaCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Pergunta clínica',
                      hintText: 'Ex: Quais os riscos e monitorização sugerida para essa combinação? (Não insira dados de pacientes)',
                    ),
                  ),
                  const SizedBox(height: 10),
                  ListenableBuilder(
                    listenable: SubscriptionService.instance,
                    builder: (context, _) {
                      final sub = SubscriptionService.instance;
                      final usadas = sub.aiMessagesUsed;
                      final limite = sub.aiMessagesLimit;
                      return Text(
                        'Consultas IA utilizadas: $usadas / $limite',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: sub.canUseAi
                              ? AppColors.textMuted
                              : AppColors.warning,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: _carregando ? null : _enviarPergunta,
                    icon: _carregando
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.auto_awesome_rounded),
                    label: Text(
                      _carregando
                          ? 'CONSULTANDO BASE...'
                          : 'CONSULTAR ASSISTENTE',
                    ),
                  ),
                  if (_erro != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.error.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.error.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Text(
                        _erro!,
                        style: const TextStyle(
                          color: AppColors.error,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                  if (_resposta.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildTextoFormatado(_resposta),
                          if (!_carregando) ...[
                            const Divider(height: 24),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      Clipboard.setData(
                                        ClipboardData(text: _resposta),
                                      );
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('Resposta copiada!'),
                                          backgroundColor: AppColors.success,
                                        ),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.copy_rounded,
                                      size: 18,
                                    ),
                                    label: const Text('Copiar'),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: _abrirModalReporte,
                                    icon: const Icon(
                                      Icons.flag_outlined,
                                      size: 18,
                                      color: AppColors.warning,
                                    ),
                                    label: const Text(
                                      'Reportar erro',
                                      style: TextStyle(
                                        color: AppColors.warning,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
