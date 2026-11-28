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
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: SelectableText(
            _guia!.textoOriginalEn,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textPrimary,
              height: 1.5,
            ),
          ),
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
