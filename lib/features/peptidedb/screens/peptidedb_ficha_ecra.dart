import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../models/peptidedb_models.dart';
import '../services/peptidedb_service.dart';
import '../widgets/peptidedb_banner.dart';
import '../../../utils/calculadora_reconstituicao_ecra.dart';

class PeptideDbFichaEcra extends StatefulWidget {
  final Composto composto;
  const PeptideDbFichaEcra({super.key, required this.composto});

  @override
  State<PeptideDbFichaEcra> createState() => _PeptideDbFichaEcraState();
}

class _PeptideDbFichaEcraState extends State<PeptideDbFichaEcra>
    with SingleTickerProviderStateMixin {
  final _service = PeptideDbService();
  late TabController _tabController;

  GuiaReconstituicao? _guia;
  List<ProtocoloPPP> _protocolos = [];
  bool _carregandoExtras = true;

  static const _abas = [
    ('A', 'Resumo / ID'),
    ('B', 'Mecanismo'),
    ('C', 'Farmacocinética'),
    ('D', 'Evidência / Reg.'),
    ('E', 'Segurança'),
    ('F', 'Referências'),
    ('PPP', 'Protocolos'),
    ('GUIA', 'Reconstituição'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _abas.length, vsync: this);
    _carregarDetalhes();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _carregarDetalhes() async {
    try {
      final res = await _service.obterDetalhesComposto(widget.composto.id);
      if (mounted) {
        setState(() {
          _guia = res.guia;
          _protocolos = res.protocolos;
        });
      }
    } catch (e) {
      debugPrint('Erro ao carregar detalhes do composto: $e');
    }
    if (mounted) setState(() => _carregandoExtras = false);
  }

  Widget _buildSecaoJson(String codigoAba) {
    final campos = widget.composto.secoes[codigoAba];
    if (campos == null || campos.isEmpty) {
      return const Center(
        child: Text(
          'Sem dados cadastrados nesta seção.',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: campos.entries.map((e) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                e.key,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              SelectableText(
                e.value,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: AppColors.textPrimary,
                  height: 1.45,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildProtocolos() {
    if (_carregandoExtras) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_protocolos.isEmpty) {
      return const Center(
        child: Text(
          'Nenhum protocolo cadastrado para este composto.',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _protocolos.length,
      itemBuilder: (context, index) {
        final p = _protocolos[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Frasco: ${p.vial ?? "N/I"}  •  Dose: ${p.dose ?? "N/I"}',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Via: ${p.via ?? "N/I"}  •  Frequência: ${p.frequencia ?? "N/I"}',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              if (p.notas != null && p.notas!.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  p.notas!,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildBotaoCalculadora() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CalculadoraReconstituicaoEcra(
                substanciaInicial: widget.composto.nome,
              ),
            ),
          );
        },
        icon: const Icon(Icons.calculate_rounded),
        label: const Text('ABRIR NA CALCULADORA DE RECONSTITUIÇÃO'),
      ),
    );
  }

  Widget _buildGuiaReconstituicao() {
    if (_carregandoExtras) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_guia == null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Guia de reconstituição não consta na base para este composto.',
              style: TextStyle(color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            _buildBotaoCalculadora(),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildBotaoCalculadora(),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.warningBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.warning.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              const Icon(Icons.science_outlined, color: AppColors.warning),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Validade pós-reconstituição: ${_guia!.validadeDias ?? "N/I"} dias • Fonte: ${_guia!.fonte ?? "N/I"} (original em inglês)',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.warning,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Builder(
          builder: (ctx) {
            final langCode = Localizations.localeOf(ctx).languageCode;
            final texto = _guia!
                .textoParaIdioma(langCode)
                .replaceAll(RegExp(r'\n{3,}'), '\n\n')
                .trim();
            final linhas = texto.split('\n');
            final String nomeSubstancia =
                linhas.isNotEmpty &&
                    !linhas.first.toLowerCase().contains('reconstituted') &&
                    !linhas.first.toLowerCase().contains('vial')
                ? linhas.first.trim()
                : '';

            final regexDiluicao = RegExp(
              r'(\d+(?:[.,]\d+)?\s*(?:mg|mcg|iu|ui))\s+(\d+(?:[.,]\d+)?\s*ml(?:\s*\([^)]+\))?)\s+(\d+(?:[.,]\d+)?\s*(?:mg|mcg|iu|ui))',
              caseSensitive: false,
            );

            // Frascos padrão mais vendidos no mercado (ordem específica -> genérica)
            const Map<String, List<String>> frascosPadraoMercado = {
              // Incretinas / Metabólicos
              'retatrutide': ['30 mg', '60 mg'],
              'tirzepatide': ['30 mg', '60 mg'],
              'semaglutide': ['5 mg', '10 mg'],
              'cagrilintide': ['5 mg', '10 mg'],
              'mazdutide': ['10 mg', '20 mg'],
              '5-amino-1mq': ['50 mg', '100 mg'],
              'aod': ['5 mg', '10 mg'],

              // Reparo, Pele & Blends
              'bpc-157': ['5 mg', '10 mg'],
              'tb-500': ['5 mg', '10 mg'],
              'wolverine': ['10 mg', '20 mg'],
              'ghk-cu': ['50 mg', '100 mg'],
              'glow': ['50 mg', '70 mg'],
              'klow': ['50 mg', '80 mg'],
              'kpv': ['5 mg', '10 mg'],
              'ara': ['10 mg', '16 mg'],
              'll-37': ['5 mg', '10 mg'],
              'snap-8': ['10 mg', '20 mg'],

              // Eixo GH & Fatores de Crescimento
              'cjc/ipa': ['10 mg', '20 mg'],
              'with dac': ['2 mg', '5 mg'],
              'cjc': ['5 mg', '10 mg'],
              'ipamorelin': ['5 mg', '10 mg'],
              'tesamorelin': ['5 mg', '10 mg'],
              'sermorelin': ['5 mg', '10 mg'],
              'ghrp-2': ['5 mg', '10 mg'],
              'ghrp-6': ['5 mg', '10 mg'],
              'hexarelin': ['2 mg', '5 mg'],
              'hgh': ['10 IU', '24 IU'],
              'igf-1': ['1 mg', '2 mg'],
              'peg-mgf': ['2 mg', '5 mg'],
              'mgf': ['2 mg', '5 mg'],

              // Hormonais, Fertilidade & Melanocortinas
              'hcg': ['5000 IU', '10000 IU'],
              'hmg': ['75 IU', '150 IU'],
              'gonadorelin': ['2 mg', '5 mg'],
              'kisspeptin': ['5 mg', '10 mg'],
              'pt-141': ['10 mg', '20 mg'],
              'oxytocin': ['5 mg', '10 mg'],
              'melanotan ii': ['10 mg', '20 mg'],
              'melanotan i': ['10 mg', '20 mg'],

              // Longevidade, Mitocondrial, Imune & Nootrópicos
              'nad+': ['500 mg', '1000 mg'],
              'glutathione': ['600 mg', '1500 mg'],
              'mots-c': ['10 mg', '40 mg'],
              'ss-31': ['10 mg', '50 mg'],
              'epitalon': ['10 mg', '50 mg'],
              'foxo4': ['10 mg', '20 mg'],
              'thymosin alpha': ['5 mg', '10 mg'],
              'thymalin': ['10 mg', '20 mg'],
              'vip': ['5 mg', '10 mg'],
              'dsip': ['5 mg', '10 mg'],
              'semax': ['10 mg', '30 mg'],
              'selank': ['5 mg', '10 mg'],
              'adamax': ['10 mg', '20 mg'],
              'admax': ['10 mg', '20 mg'],
            };

            final Map<String, List<({String agua, String dose})>> porFrasco =
                {};
            final List<({String objetivo, String dose, String freq})>
            guiaDoses = [];
            final List<String> notasExtras = [];

            void adicionarFrascoPadrao(String frasco) {
              if (porFrasco.containsKey(frasco)) return;
              final mVal = RegExp(
                r'^(\d+(?:[.,]\d+)?)\s*(mg|mcg|iu|ui)$',
                caseSensitive: false,
              ).firstMatch(frasco);
              if (mVal == null) return;
              final total = double.tryParse(
                mVal.group(1)!.replaceAll(',', '.'),
              );
              final unid = mVal.group(2)!;
              if (total == null || total <= 0) return;

              String fmtDose(double v) {
                final s = v
                    .toStringAsFixed(2)
                    .replaceAll(RegExp(r'\.?0+$'), '');
                return '$s $unid';
              }

              porFrasco[frasco] = [
                (agua: '2 mL (200 UI)', dose: fmtDose(total / 20)),
                (agua: '3 mL (300 UI)', dose: fmtDose(total / 30)),
              ];
            }

            final chaveSubstancia = nomeSubstancia.toLowerCase();
            final List<String>? frascosOverride = frascosPadraoMercado.entries
                .where((e) => chaveSubstancia.contains(e.key))
                .map((e) => e.value)
                .firstOrNull;

            if (frascosOverride != null) {
              for (final f in frascosOverride) {
                adicionarFrascoPadrao(f);
              }
            }

            bool emGuiaDosagem = false;

            for (final raw in linhas) {
              final linha = raw.trim();
              if (linha.isEmpty) continue;
              final lower = linha.toLowerCase();

              if (lower.contains('dosing guide') ||
                  lower.contains('therapeutic objective') ||
                  lower.contains('guia de dosagem') ||
                  lower.contains('guía de dosificación') ||
                  lower.contains('objetivo terapêutico') ||
                  lower.contains('objetivo terapéutico')) {
                emGuiaDosagem = true;
                continue;
              }
              if (lower.contains('vial strength') ||
                  lower.contains('bac water') ||
                  lower.contains('reconstituted on:') ||
                  lower.contains('expiry') ||
                  lower.contains('água bac') ||
                  lower.contains('agua bac') ||
                  lower.contains('reconstituído em') ||
                  lower.contains('reconstituido el') ||
                  lower.contains('validade') ||
                  lower.contains('caducidad') ||
                  lower.contains('vencimiento')) {
                continue;
              }

              if (!emGuiaDosagem) {
                if (frascosOverride == null) {
                  final m = regexDiluicao.firstMatch(linha);
                  if (m != null) {
                    adicionarFrascoPadrao(m.group(1)!.trim());
                  }
                }
              } else {
                final partes = linha
                    .split(RegExp(r'\s{2,}'))
                    .map((e) => e.trim())
                    .where((e) => e.isNotEmpty)
                    .toList();

                if (partes.length >= 2) {
                  guiaDoses.add((
                    objetivo: partes[0],
                    dose: partes[1],
                    freq: partes.length >= 3 ? partes.sublist(2).join(' ') : '',
                  ));
                } else if (guiaDoses.isNotEmpty) {
                  final ult = guiaDoses.removeLast();
                  final ehContinuaObj =
                      linha.startsWith('(') ||
                      (linha.length < 24 && !linha.contains(';'));
                  guiaDoses.add((
                    objetivo: ehContinuaObj
                        ? '${ult.objetivo} $linha'
                        : ult.objetivo,
                    dose: ult.dose,
                    freq: ehContinuaObj
                        ? ult.freq
                        : (ult.freq.isEmpty ? linha : '${ult.freq} $linha'),
                  ));
                } else {
                  notasExtras.add(linha);
                }
              }
            }

            // Fallback seguro caso algum guia tenha formato diferente
            if (porFrasco.isEmpty && guiaDoses.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: SelectionArea(
                  child: Text(
                    texto,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textPrimary,
                      height: 1.5,
                    ),
                  ),
                ),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (porFrasco.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.only(bottom: 2),
                    child: Text(
                      'TABELA DE DILUIÇÃO POR FRASCO',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Padrão 2 mL e 3 mL • Para outros volumes, use a Calculadora acima.',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                  ...porFrasco.entries.map((entry) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: const BoxDecoration(
                              color: AppColors.surfaceHighlight,
                              border: Border(
                                bottom: BorderSide(color: AppColors.border),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.science_rounded,
                                  size: 17,
                                  color: AppColors.primary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    nomeSubstancia.isNotEmpty
                                        ? '$nomeSubstancia • Frasco ${entry.key}'
                                        : 'Frasco de ${entry.key}',
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'Dose / 10 UI',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ...entry.value.asMap().entries.map((item) {
                            final idx = item.key;
                            final d = item.value;
                            final mUi = RegExp(
                              r'(\d+)\s*UI',
                              caseSensitive: false,
                            ).firstMatch(d.agua);
                            final totalUi = mUi != null
                                ? int.tryParse(mUi.group(1)!)
                                : null;
                            final doses10Ui = totalUi != null
                                ? (totalUi / 10).floor()
                                : null;
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: idx.isOdd
                                    ? AppColors.surfaceInner
                                    : Colors.transparent,
                                border: idx > 0
                                    ? Border(
                                        top: BorderSide(
                                          color: AppColors.border.withValues(
                                            alpha: 0.5,
                                          ),
                                          width: 0.7,
                                        ),
                                      )
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.water_drop_outlined,
                                    size: 16,
                                    color: AppColors.textSecondary,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Água BAC: ${d.agua}',
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: AppColors.textPrimary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        if (doses10Ui != null)
                                          Text(
                                            'Rendimento: $doses10Ui doses de 10 UI',
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(
                                        alpha: 0.14,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: AppColors.primary.withValues(
                                          alpha: 0.4,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      d.dose,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    );
                  }),
                ],
                if (guiaDoses.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text(
                      'GUIA DE DOSAGEM (REFERÊNCIA)',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  ...guiaDoses.map((g) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  g.objetivo,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                    height: 1.3,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withValues(
                                    alpha: 0.14,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: AppColors.success.withValues(
                                      alpha: 0.45,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  g.dose,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.success,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (g.freq.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              g.freq,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textSecondary,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }),
                ],
                if (notasExtras.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      notasExtras.join('\n'),
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.composto;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              c.nome,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
            ),
            Text(
              '${c.id} • ${c.versaoDado ?? ""}',
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          tabs: _abas.map((a) => Tab(text: a.$2)).toList(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const PeptideDbBanner(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: _abas.map((a) {
                  if (a.$1 == 'PPP') return _buildProtocolos();
                  if (a.$1 == 'GUIA') return _buildGuiaReconstituicao();
                  return _buildSecaoJson(a.$1);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
