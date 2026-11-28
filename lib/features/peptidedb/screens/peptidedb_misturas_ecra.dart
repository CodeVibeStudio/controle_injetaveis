import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../engines/peptidedb_misturas_engine.dart';
import '../models/peptidedb_models.dart';
import '../services/peptidedb_service.dart';
import '../widgets/peptidedb_banner.dart';
import 'peptidedb_assistente_ecra.dart';

class PeptideDbMisturasEcra extends StatefulWidget {
  final List<Composto> compostos;
  const PeptideDbMisturasEcra({super.key, required this.compostos});

  @override
  State<PeptideDbMisturasEcra> createState() => _PeptideDbMisturasEcraState();
}

class _PeptideDbMisturasEcraState extends State<PeptideDbMisturasEcra> {
  final _service = PeptideDbService();
  final _buscaCtrl = TextEditingController();

  final List<Composto> _selecionados = [];
  List<RegraInteracao> _regras = [];
  String _busca = '';
  bool _carregandoRegras = true;

  @override
  void initState() {
    super.initState();
    _carregarRegras();
  }

  @override
  void dispose() {
    _buscaCtrl.dispose();
    super.dispose();
  }

  Future<void> _carregarRegras() async {
    try {
      final lista = await _service.listarRegrasInteracao();
      if (mounted) setState(() => _regras = lista);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao carregar regras de interação: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
    if (mounted) setState(() => _carregandoRegras = false);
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
        .take(8)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final alertas = PeptideDbMisturasEngine.avaliar(
      selecionados: _selecionados,
      regras: _regras,
    );
    final sugestoes = _sugestoes;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Misturas & Alertas',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          if (_selecionados.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_rounded),
              tooltip: 'Limpar seleção',
              onPressed: () => setState(() => _selecionados.clear()),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const PeptideDbBanner(),
            Expanded(
              child: _carregandoRegras
                  ? const Center(child: CircularProgressIndicator())
                  : ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        TextField(
                          controller: _buscaCtrl,
                          onChanged: (v) => setState(() => _busca = v),
                          decoration: InputDecoration(
                            hintText:
                                'Adicionar composto (ex: BPC-157, CJC-1295)...',
                            prefixIcon: const Icon(Icons.science_outlined),
                            suffixIcon: _busca.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(
                                      Icons.close_rounded,
                                      size: 18,
                                    ),
                                    onPressed: () {
                                      _buscaCtrl.clear();
                                      setState(() => _busca = '');
                                    },
                                  )
                                : null,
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
                                  subtitle: Text(
                                    c.id,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColors.textMuted,
                                    ),
                                  ),
                                  trailing: const Icon(
                                    Icons.add_circle_outline_rounded,
                                    color: AppColors.primary,
                                  ),
                                  onTap: () {
                                    setState(() {
                                      _selecionados.add(c);
                                      _busca = '';
                                      _buscaCtrl.clear();
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          ),
                        if (_selecionados.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _selecionados.map((c) {
                              return InputChip(
                                label: Text(
                                  c.nome,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primary,
                                  ),
                                ),
                                backgroundColor: AppColors.surfaceHighlight,
                                side: const BorderSide(
                                  color: AppColors.borderHighlight,
                                ),
                                deleteIconColor: AppColors.primary,
                                onDeleted: () {
                                  setState(
                                    () => _selecionados.removeWhere(
                                      (s) => s.id == c.id,
                                    ),
                                  );
                                },
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () {
                              final nomes = _selecionados
                                  .map((c) => c.nome)
                                  .join(' + ');
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PeptideDbAssistenteEcra(
                                    compostos: widget.compostos,
                                    compostosIniciais: List.of(_selecionados),
                                    perguntaInicial:
                                        'Analise a combinação de $nomes: riscos, interações, compatibilidade e monitorização sugerida.',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.auto_awesome_rounded),
                            label: const Text('ANALISAR COMBINAÇÃO COM IA'),
                          ),
                        ],
                        const SizedBox(height: 18),
                        if (_selecionados.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Text(
                              'Adicione um ou mais compostos acima para rodar o motor determinístico de regras de interação.',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: AppColors.textSecondary,
                                height: 1.4,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          )
                        else if (alertas.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Text(
                              'Nenhum alerta cadastrado para esta seleção.\n\nAtenção: ausência de alerta não significa que a combinação seja segura.',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                                height: 1.4,
                              ),
                            ),
                          )
                        else
                          ...alertas.map((al) {
                            final bool isAlto = al.severidade == 'ALTO';
                            final bool isMedio = al.severidade == 'MÉDIO';

                            final Color cor = isAlto
                                ? AppColors.error
                                : (isMedio
                                      ? AppColors.warning
                                      : AppColors.primary);
                            final IconData icone = isAlto
                                ? Icons.gpp_bad_rounded
                                : (isMedio
                                      ? Icons.warning_amber_rounded
                                      : Icons.info_outline_rounded);

                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: cor.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: cor.withValues(alpha: 0.5),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(icone, color: cor, size: 20),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          '[${al.severidade}] ${al.titulo}',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w800,
                                            color: cor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.surfaceInner,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      al.statusRevisao == 'validado'
                                          ? 'Validada por especialista'
                                          : 'Pendente de revisão',
                                      style: const TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    al.descricao,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.textPrimary,
                                      height: 1.4,
                                    ),
                                  ),
                                  if (al.fonte.isNotEmpty) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      'Fonte: ${al.fonte}',
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            );
                          }),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
