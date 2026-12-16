// Ficheiro: lib/utils/pressao_arterial_ecra.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import '../i18n/translations.g.dart';
import '../services/subscription_service.dart';
import '../widgets/soft_paywall_modal.dart';

typedef ListaMedicoes = List;

class ClassificacaoPA {
  final String rotulo;
  final Color cor;
  final int nivel; // 0=normal, 1=pre, 2=est1, 3=est2, 4=est3

  const ClassificacaoPA(this.rotulo, this.cor, this.nivel);
}

class PressaoArterialEcra extends StatefulWidget {
  const PressaoArterialEcra({super.key});

  @override
  State<PressaoArterialEcra> createState() => _PressaoArterialEcraState();
}

class _PressaoArterialEcraState extends State<PressaoArterialEcra> {
  final supabase = Supabase.instance.client;

  bool carregando = true;
  int diasFiltro = 7;
  ListaMedicoes medicoes = [];

  Map<String, String> get momentosLabel => t.pressao.momentos;

  @override
  void initState() {
    super.initState();
    _carregarDados();
  }

  Future<void> _carregarDados() async {
    setState(() => carregando = true);
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) {
      setState(() => carregando = false);
      return;
    }

    try {
      final resp = await supabase
          .from('medicoes_pressao')
          .select()
          .eq('user_id', userId)
          .order('data_hora', ascending: false);

      if (mounted) {
        setState(() {
          medicoes = ListaMedicoes.from(resp);
        });
      }
    } catch (e) {
      debugPrint('Erro ao carregar medições de pressão: $e');
    }

    if (mounted) setState(() => carregando = false);
  }

  /// Classificação conforme Diretriz Brasileira de Hipertensão Arterial 2025 (SBC/SBH/SBN)
  ClassificacaoPA _classificarPA(int pas, int pad) {
    if (pas >= 180 || pad >= 110) {
      return ClassificacaoPA(t.pressao.class_est3, AppColors.error, 4);
    }
    if (pas >= 160 || pad >= 100) {
      return ClassificacaoPA(t.pressao.class_est2, AppColors.error, 3);
    }
    if (pas >= 140 || pad >= 90) {
      return ClassificacaoPA(t.pressao.class_est1, const Color(0xFFFF7043), 2);
    }
    if (pas >= 120 || pad >= 80) {
      return ClassificacaoPA(t.pressao.class_pre, AppColors.warning, 1);
    }
    return ClassificacaoPA(t.pressao.class_normal, AppColors.success, 0);
  }

  ListaMedicoes get _medicoesFiltradas {
    final limite = DateTime.now().subtract(Duration(days: diasFiltro));
    return medicoes.where((m) {
      final dt = DateTime.tryParse(m['data_hora'].toString())?.toLocal();
      return dt != null && !dt.isBefore(limite);
    }).toList();
  }

  String _formatarDataHora(String iso) {
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return iso;
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$d/$m • $h:$min';
  }

  String _formatarCurtaGrafico(String iso) {
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return '';
    return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}';
  }

  Future<void> _deletarMedicao(dynamic id) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          t.pressao.excluir_titulo,
          style: const TextStyle(
            color: AppColors.error,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(t.pressao.excluir_desc),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(t.geral.cancelar),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.pop(ctx, true),
                  child: Text(t.evolucao.btn_excluir),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    try {
      await supabase.from('medicoes_pressao').delete().eq('id', id);
      if (mounted) {
        _carregarDados();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Medição excluída com sucesso!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao excluir: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _abrirModalMedicao({
    Map<String, dynamic>? registroEditado,
  }) async {
    final bool modoEdicao = registroEditado != null;
    DateTime dataHora = modoEdicao
        ? (DateTime.tryParse(registroEditado['data_hora'].toString())
                  ?.toLocal() ??
              DateTime.now())
        : DateTime.now();

    final pasCtrl = TextEditingController(
      text: modoEdicao ? registroEditado['sistolica'].toString() : '',
    );
    final padCtrl = TextEditingController(
      text: modoEdicao ? registroEditado['diastolica'].toString() : '',
    );
    final bpmCtrl = TextEditingController(
      text: modoEdicao && registroEditado['bpm'] != null
          ? registroEditado['bpm'].toString()
          : '',
    );

    // Pré-preenche medicações orais com o último registro salvo para evitar retrabalho
    final ultimaOral = medicoes.isNotEmpty
        ? (medicoes.first['medicacoes_orais'] ?? '').toString()
        : '';
    final oraisCtrl = TextEditingController(
      text: modoEdicao
          ? (registroEditado['medicacoes_orais'] ?? '').toString()
          : ultimaOral,
    );
    final obsCtrl = TextEditingController(
      text: modoEdicao ? (registroEditado['observacoes'] ?? '').toString() : '',
    );

    String momento = modoEdicao
        ? (registroEditado['momento'] ?? 'jejum').toString()
        : (dataHora.hour < 11
              ? 'jejum'
              : (dataHora.hour < 18 ? 'tarde' : 'noite'));
    bool salvando = false;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.border),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setStateModal) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 20,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.monitor_heart_rounded,
                            color: AppColors.primary,
                            size: 26,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              modoEdicao
                                  ? 'Editar Medição de Pressão'
                                  : 'Nova Medição de Pressão',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.close_rounded,
                              color: AppColors.textSecondary,
                            ),
                            onPressed: () => Navigator.pop(ctx),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Data e Hora
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                final d = await showDatePicker(
                                  context: context,
                                  initialDate: dataHora,
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime.now(),
                                );
                                if (d != null) {
                                  setStateModal(() {
                                    dataHora = DateTime(
                                      d.year,
                                      d.month,
                                      d.day,
                                      dataHora.hour,
                                      dataHora.minute,
                                    );
                                  });
                                }
                              },
                              child: InputDecorator(
                                decoration: const InputDecoration(
                                  labelText: 'Data',
                                  isDense: true,
                                ),
                                child: Text(
                                  '${dataHora.day.toString().padLeft(2, '0')}/${dataHora.month.toString().padLeft(2, '0')}/${dataHora.year}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                final h = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.fromDateTime(dataHora),
                                );
                                if (h != null) {
                                  setStateModal(() {
                                    dataHora = DateTime(
                                      dataHora.year,
                                      dataHora.month,
                                      dataHora.day,
                                      h.hour,
                                      h.minute,
                                    );
                                  });
                                }
                              },
                              child: InputDecorator(
                                decoration: const InputDecoration(
                                  labelText: 'Hora',
                                  isDense: true,
                                ),
                                child: Text(
                                  '${dataHora.hour.toString().padLeft(2, '0')}:${dataHora.minute.toString().padLeft(2, '0')}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Sistólica, Diastólica e BPM lado a lado
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: pasCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Sistólica',
                                hintText: '120',
                                suffixText: 'mmHg',
                                suffixStyle: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textMuted,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 12,
                                ),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: padCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Diastólica',
                                hintText: '80',
                                suffixText: 'mmHg',
                                suffixStyle: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textMuted,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 12,
                                ),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: bpmCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Pulso',
                                hintText: '70',
                                suffixText: 'bpm',
                                suffixStyle: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textMuted,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 12,
                                ),
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Momento (chips)
                      const Text(
                        'Momento da Aferição',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: momentosLabel.entries.map((entry) {
                          final sel = momento == entry.key;
                          return ChoiceChip(
                            label: Text(
                              entry.value,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: sel
                                    ? AppColors.primaryDarkText
                                    : AppColors.textSecondary,
                              ),
                            ),
                            selected: sel,
                            selectedColor: AppColors.primary,
                            backgroundColor: AppColors.surfaceInner,
                            onSelected: (_) =>
                                setStateModal(() => momento = entry.key),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),

                      // Medicações Orais / Comprimidos
                      TextField(
                        controller: oraisCtrl,
                        decoration: const InputDecoration(
                          labelText:
                              'Medicações Orais / Suplementos (opcional)',
                          hintText: 'Ex: Clembuterol 40mcg, T4 10mg...',
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Observações pontuais
                      TextField(
                        controller: obsCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Observações (opcional)',
                          hintText: 'Ex: 4h após dose, leve dor de cabeça...',
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 16),

                      salvando
                          ? const Center(child: CircularProgressIndicator())
                          : ElevatedButton.icon(
                              onPressed: () async {
                                final userId = supabase.auth.currentUser?.id;
                                if (userId == null) return;

                                final pas = int.tryParse(pasCtrl.text.trim());
                                final pad = int.tryParse(padCtrl.text.trim());
                                final bpm = bpmCtrl.text.trim().isEmpty
                                    ? null
                                    : int.tryParse(bpmCtrl.text.trim());

                                if (pas == null ||
                                    pad == null ||
                                    pas < 50 ||
                                    pas > 300 ||
                                    pad < 30 ||
                                    pad > 200) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Informe valores válidos de Sistólica e Diastólica.',
                                      ),
                                      backgroundColor: AppColors.warning,
                                    ),
                                  );
                                  return;
                                }

                                setStateModal(() => salvando = true);
                                try {
                                  final meds = await supabase
                                      .from('medicamentos')
                                      .select('nome');
                                  final ativos = meds
                                      .map((e) => e['nome'].toString())
                                      .where(
                                        (n) =>
                                            !n.startsWith('[Arquivado]') &&
                                            !n.startsWith('[Oculto]'),
                                      )
                                      .toList();

                                  final payload = {
                                    'user_id': userId,
                                    'data_hora': dataHora
                                        .toUtc()
                                        .toIso8601String(),
                                    'sistolica': pas,
                                    'diastolica': pad,
                                    'bpm': bpm,
                                    'momento': momento,
                                    'medicacoes_orais': oraisCtrl.text.trim(),
                                    'protocolo_ativo': ativos,
                                    'observacoes': obsCtrl.text.trim(),
                                  };

                                  if (modoEdicao) {
                                    await supabase
                                        .from('medicoes_pressao')
                                        .update(payload)
                                        .eq('id', registroEditado['id']);
                                  } else {
                                    await supabase
                                        .from('medicoes_pressao')
                                        .insert(payload);
                                  }

                                  if (context.mounted) {
                                    Navigator.pop(ctx);
                                    _carregarDados();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Medição registrada com sucesso!',
                                        ),
                                        backgroundColor: AppColors.success,
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  setStateModal(() => salvando = false);
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Erro ao salvar: $e'),
                                        backgroundColor: AppColors.error,
                                      ),
                                    );
                                  }
                                }
                              },
                              icon: const Icon(Icons.save_rounded),
                              label: const Text('SALVAR MEDIÇÃO'),
                            ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );

    pasCtrl.dispose();
    padCtrl.dispose();
    bpmCtrl.dispose();
    oraisCtrl.dispose();
    obsCtrl.dispose();
  }

  String _gerarRelatorioPressao() {
    final lista = _medicoesFiltradas;
    final buf = StringBuffer();
    buf.writeln('DIÁRIO DE PRESSÃO ARTERIAL (MRPA)');
    buf.writeln(
      'App Controle de Injetáveis • Período: Últimos $diasFiltro dias\n',
    );

    if (lista.isEmpty) {
      buf.writeln('Nenhuma medição registrada neste período.');
      return buf.toString();
    }

    final mediaPas =
        lista.map((m) => m['sistolica'] as int).reduce((a, b) => a + b) /
        lista.length;
    final mediaPad =
        lista.map((m) => m['diastolica'] as int).reduce((a, b) => a + b) /
        lista.length;
    final bpms = lista
        .where((m) => m['bpm'] != null)
        .map((m) => m['bpm'] as int)
        .toList();
    final mediaBpm = bpms.isEmpty
        ? null
        : bpms.reduce((a, b) => a + b) / bpms.length;

    buf.writeln(
      '📊 MÉDIA DO PERÍODO (${lista.length} medições): ${mediaPas.round()} x ${mediaPad.round()} mmHg${mediaBpm != null ? " • ${mediaBpm.round()} bpm" : ""}',
    );
    if (mediaPas >= 130 || mediaPad >= 80) {
      buf.writeln(
        '⚠️ Média residencial acima da meta MRPA (< 130x80 mmHg - SBC 2025).',
      );
    }
    buf.writeln('');

    final orais = (lista.first['medicacoes_orais'] ?? '').toString().trim();
    if (orais.isNotEmpty) {
      buf.writeln('💊 Medicações Orais / Suplementos: $orais');
    }
    if (lista.first['protocolo_ativo'] is List &&
        (lista.first['protocolo_ativo'] as List).isNotEmpty) {
      buf.writeln(
        '💉 Protocolo Injetável Ativo: ${(lista.first['protocolo_ativo'] as List).join(', ')}',
      );
    }
    buf.writeln('');

    buf.writeln('📋 HISTÓRICO DE AFERIÇÕES:');
    for (final m in lista) {
      final momentTxt = momentosLabel[m['momento']] ?? m['momento'];
      final bpmTxt = m['bpm'] != null ? ' | ${m['bpm']} bpm' : '';
      final obsTxt = (m['observacoes'] ?? '').toString().trim().isNotEmpty
          ? ' (${m['observacoes']})'
          : '';
      buf.writeln(
        '• ${_formatarDataHora(m['data_hora'].toString())} — ${m['sistolica']}x${m['diastolica']} mmHg$bpmTxt [$momentTxt]$obsTxt',
      );
    }

    buf.writeln(
      '\nAviso: Monitoramento residencial para apoio à avaliação médica (Diretriz SBC 2025).',
    );
    return buf.toString();
  }

  Future<void> _enviarEmail() async {
    if (!SubscriptionService.instance.isPro) {
      await showSoftPaywallModal(
        context,
        title: t.pro.features.labEngine,
        description: t.pro.subtitle,
        icon: Icons.email_outlined,
      );
      return;
    }
    final emailUsuario = supabase.auth.currentUser?.email ?? '';
    final corpo = _gerarRelatorioPressao();
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: emailUsuario,
      query:
          'subject=${Uri.encodeComponent("Diário de Pressão Arterial (MRPA) - Controle de Injetáveis")}&body=${Uri.encodeComponent(corpo)}',
    );
    if (!await launchUrl(emailUri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Não foi possível abrir o aplicativo de e-mail.'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Widget _buildResumoEMedia(ListaMedicoes lista) {
    if (lista.isEmpty) return const SizedBox.shrink();

    final mediaPas =
        lista.map((m) => m['sistolica'] as int).reduce((a, b) => a + b) /
        lista.length;
    final mediaPad =
        lista.map((m) => m['diastolica'] as int).reduce((a, b) => a + b) /
        lista.length;
    final bpms = lista
        .where((m) => m['bpm'] != null)
        .map((m) => m['bpm'] as int)
        .toList();
    final mediaBpm = bpms.isEmpty
        ? null
        : bpms.reduce((a, b) => a + b) / bpms.length;

    final alertaMrpa = mediaPas >= 130 || mediaPad >= 80;
    final corBorda = alertaMrpa ? AppColors.warning : AppColors.success;

    return Card(
      color: alertaMrpa ? AppColors.warningBg : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: corBorda.withValues(alpha: 0.55)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  alertaMrpa
                      ? Icons.warning_amber_rounded
                      : Icons.verified_rounded,
                  color: corBorda,
                  size: 22,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    t.pressao.media_titulo(dias: diasFiltro, qtd: lista.length),
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  '${mediaPas.round()} × ${mediaPad.round()}',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: corBorda,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'mmHg',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (mediaBpm != null) ...[
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceInner,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.favorite_rounded,
                          size: 16,
                          color: AppColors.error,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${mediaBpm.round()} bpm',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
            if (alertaMrpa) ...[
              const SizedBox(height: 8),
              Text(
                t.pressao.alerta_mrpa,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildGraficoDuplo(ListaMedicoes lista) {
    if (!SubscriptionService.instance.isPro) {
      return Card(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border),
        ),
        child: ListTile(
          leading: const Icon(
            Icons.lock_outline_rounded,
            color: AppColors.primary,
          ),
          title: Text(
            t.pressao.grafico_pro_titulo,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          subtitle: Text(
            t.pressao.grafico_pro_sub,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          onTap: () => showSoftPaywallModal(
            context,
            title: t.pro.features.clinicalEvolution,
            description: t.pro.subtitle,
            icon: Icons.show_chart_rounded,
          ),
        ),
      );
    }

    if (lista.length < 2) {
      return Container(
        height: 150,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: const Text(
          'Registre pelo menos 2 medições no período para ver o gráfico.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
        ),
      );
    }

    final cronologico = lista.reversed.toList();
    final spotsPas = <FlSpot>[];
    final spotsPad = <FlSpot>[];

    for (int i = 0; i < cronologico.length; i++) {
      spotsPas.add(
        FlSpot(i.toDouble(), (cronologico[i]['sistolica'] as int).toDouble()),
      );
      spotsPad.add(
        FlSpot(i.toDouble(), (cronologico[i]['diastolica'] as int).toDouble()),
      );
    }

    return Container(
      height: 250,
      padding: const EdgeInsets.fromLTRB(10, 20, 18, 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: (cronologico.length - 1).toDouble(),
          minY: 50,
          maxY: 190,
          gridData: const FlGridData(show: true, drawVerticalLine: false),
          borderData: FlBorderData(show: false),
          rangeAnnotations: RangeAnnotations(
            horizontalRangeAnnotations: [
              HorizontalRangeAnnotation(
                y1: 60,
                y2: 120,
                color: AppColors.success.withValues(alpha: 0.08),
              ),
            ],
          ),
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              HorizontalLine(
                y: 140,
                color: AppColors.error.withValues(alpha: 0.55),
                strokeWidth: 1.2,
                dashArray: [6, 4],
              ),
              HorizontalLine(
                y: 90,
                color: AppColors.warning.withValues(alpha: 0.55),
                strokeWidth: 1.2,
                dashArray: [6, 4],
              ),
            ],
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 36,
                interval: 20,
                getTitlesWidget: (v, _) => Text(
                  v.toInt().toString(),
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: (cronologico.length / 4).ceilToDouble().clamp(1, 10),
                getTitlesWidget: (v, _) {
                  final idx = v.toInt();
                  if (idx < 0 || idx >= cronologico.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      _formatarCurtaGrafico(
                        cronologico[idx]['data_hora'].toString(),
                      ),
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textMuted,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spotsPas,
              isCurved: true,
              color: AppColors.primary,
              barWidth: 3,
              dotData: const FlDotData(show: true),
            ),
            LineChartBarData(
              spots: spotsPad,
              isCurved: true,
              color: AppColors.success,
              barWidth: 3,
              dotData: const FlDotData(show: true),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtradas = _medicoesFiltradas;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          t.pressao.titulo,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.email_outlined),
            tooltip: t.pressao.tooltip_email,
            onPressed: _enviarEmail,
          ),
          IconButton(
            icon: const Icon(Icons.copy_rounded),
            tooltip: t.pressao.tooltip_copiar,
            onPressed: () async {
              if (!SubscriptionService.instance.isPro) {
                await showSoftPaywallModal(
                  context,
                  title: t.pro.features.labEngine,
                  description: t.pro.subtitle,
                  icon: Icons.copy_rounded,
                );
                return;
              }
              Clipboard.setData(ClipboardData(text: _gerarRelatorioPressao()));
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Relatório de pressão copiado!'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirModalMedicao(),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.primaryDarkText,
        icon: const Icon(Icons.add_rounded),
        label: Text(
          t.pressao.btn_medir,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: carregando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
              children: [
                // Filtro de período
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [7, 14, 30, 90].map((d) {
                    final sel = diasFiltro == d;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: ChoiceChip(
                          label: Center(
                            child: Text(
                              '${d}d',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: sel
                                    ? AppColors.primaryDarkText
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ),
                          selected: sel,
                          selectedColor: AppColors.primary,
                          backgroundColor: AppColors.surface,
                          onSelected: (_) => setState(() => diasFiltro = d),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),

                if (filtradas.isEmpty)
                  Card(
                    color: AppColors.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: AppColors.border),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(22),
                      child: Column(
                        children: [
                          Icon(
                            Icons.monitor_heart_outlined,
                            size: 42,
                            color: AppColors.primary,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Nenhuma medição nos últimos dias',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Registre sua pressão ao acordar (em jejum) e 4h a 6h depois para acompanhar a resposta ao protocolo.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  _buildResumoEMedia(filtradas),
                  const SizedBox(height: 12),
                  _buildGraficoDuplo(filtradas),
                  const SizedBox(height: 16),
                  const Text(
                    'Histórico de Aferições',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...filtradas.map((m) {
                    final pas = m['sistolica'] as int;
                    final pad = m['diastolica'] as int;
                    final clas = _classificarPA(pas, pad);
                    final bpmTxt = m['bpm'] != null ? ' • ${m['bpm']} bpm' : '';
                    final orais = (m['medicacoes_orais'] ?? '')
                        .toString()
                        .trim();
                    final obs = (m['observacoes'] ?? '').toString().trim();

                    return Card(
                      color: AppColors.surface,
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: clas.cor.withValues(alpha: 0.45),
                        ),
                      ),
                      child: ListTile(
                        leading: Container(
                          width: 10,
                          height: 44,
                          decoration: BoxDecoration(
                            color: clas.cor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        title: Text(
                          '$pas × $pad mmHg$bpmTxt',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${_formatarDataHora(m['data_hora'].toString())} • ${momentosLabel[m['momento']] ?? m['momento']}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            Text(
                              clas.rotulo,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: clas.cor,
                              ),
                            ),
                            if (orais.isNotEmpty)
                              Text(
                                'Orais: $orais',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: AppColors.primary,
                                ),
                              ),
                            if (obs.isNotEmpty)
                              Text(
                                obs,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: AppColors.textMuted,
                                ),
                              ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: AppColors.warning,
                                size: 20,
                              ),
                              onPressed: () =>
                                  _abrirModalMedicao(registroEditado: m),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                color: AppColors.error,
                                size: 20,
                              ),
                              onPressed: () => _deletarMedicao(m['id']),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ],
            ),
    );
  }
}
