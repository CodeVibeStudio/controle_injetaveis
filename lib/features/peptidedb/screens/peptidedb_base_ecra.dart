import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../models/peptidedb_models.dart';
import '../services/peptidedb_service.dart';
import '../widgets/peptidedb_banner.dart';
import 'peptidedb_ficha_ecra.dart';
import 'peptidedb_misturas_ecra.dart';
import 'peptidedb_assistente_ecra.dart';

class PeptideDbBaseEcra extends StatefulWidget {
  const PeptideDbBaseEcra({super.key});

  @override
  State<PeptideDbBaseEcra> createState() => _PeptideDbBaseEcraState();
}

class _PeptideDbBaseEcraState extends State<PeptideDbBaseEcra> {
  final _service = PeptideDbService();
  final _buscaCtrl = TextEditingController();

  List<Composto> _compostos = [];
  List<String> _areas = [];
  String _busca = '';
  String _filtroArea = '';
  String _filtroNivel = '';
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  @override
  void dispose() {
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

  Future<void> _carregar() async {
    setState(() => _carregando = true);
    try {
      final lista = await _service.listarCompostos();
      final setAreas = <String>{};
      for (final c in lista) {
        setAreas.addAll(c.categorias);
      }
      final areasOrdenadas = setAreas.toList()..sort();
      if (mounted) {
        setState(() {
          _compostos = lista;
          _areas = areasOrdenadas;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao carregar compostos: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
    if (mounted) setState(() => _carregando = false);
  }

  Color _corEvidencia(String nivel) {
    if (nivel.contains('A')) return AppColors.success;
    if (nivel.contains('B')) return AppColors.primary;
    if (nivel.contains('C')) return AppColors.warning;
    if (nivel.contains('D')) return AppColors.error;
    return AppColors.textMuted;
  }

  List<Composto> get _filtrados {
    final q = _normalizar(_busca.trim());
    return _compostos.where((c) {
      if (q.isNotEmpty) {
        final texto = _normalizar(
          '${c.id} ${c.nome} ${c.sigla ?? ''} ${c.familia ?? ''}',
        );
        if (!texto.contains(q)) return false;
      }
      if (_filtroArea.isNotEmpty && !c.categorias.contains(_filtroArea)) {
        return false;
      }
      if (_filtroNivel.isNotEmpty &&
          !(c.evidenciaGrau ?? '').contains('Nível $_filtroNivel')) {
        return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final lista = _filtrados;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'PeptideDB BR',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
            ),
            Text(
              '${_compostos.length} compostos clínicos',
              style: const TextStyle(
                fontSize: 11.5,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.science_outlined),
            tooltip: 'Misturas & Alertas',
            onPressed: _carregando
                ? null
                : () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PeptideDbMisturasEcra(compostos: _compostos),
                    ),
                  ),
          ),
          IconButton(
            icon: const Icon(Icons.auto_awesome_rounded),
            tooltip: 'Assistente Clínico IA',
            onPressed: _carregando
                ? null
                : () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PeptideDbAssistenteEcra(compostos: _compostos),
                    ),
                  ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const PeptideDbBanner(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Column(
                children: [
                  TextField(
                    controller: _buscaCtrl,
                    onChanged: (v) => setState(() => _busca = v),
                    decoration: InputDecoration(
                      hintText: 'Buscar nome, sigla, ID ou família...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _busca.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close_rounded, size: 18),
                              onPressed: () {
                                _buscaCtrl.clear();
                                setState(() => _busca = '');
                              },
                            )
                          : null,
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: DropdownButtonFormField<String>(
                          initialValue: _filtroArea,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Área científica',
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 10,
                            ),
                          ),
                          items: [
                            const DropdownMenuItem(
                              value: '',
                              child: Text(
                                'Todas as áreas',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            ..._areas.map(
                              (a) => DropdownMenuItem(
                                value: a,
                                child: Text(a, overflow: TextOverflow.ellipsis),
                              ),
                            ),
                          ],
                          onChanged: (v) =>
                              setState(() => _filtroArea = v ?? ''),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: DropdownButtonFormField<String>(
                          initialValue: _filtroNivel,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Evidência',
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 10,
                            ),
                          ),
                          items: const [
                            DropdownMenuItem(value: '', child: Text('Todos')),
                            DropdownMenuItem(
                              value: 'A',
                              child: Text('Nível A'),
                            ),
                            DropdownMenuItem(
                              value: 'B',
                              child: Text('Nível B'),
                            ),
                            DropdownMenuItem(
                              value: 'C',
                              child: Text('Nível C'),
                            ),
                          ],
                          onChanged: (v) =>
                              setState(() => _filtroNivel = v ?? ''),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: _carregando
                  ? const Center(child: CircularProgressIndicator())
                  : lista.isEmpty
                  ? const Center(
                      child: Text(
                        'Nenhum composto encontrado.',
                        style: TextStyle(color: AppColors.textMuted),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: lista.length,
                      itemBuilder: (context, index) {
                        final c = lista[index];
                        final nivelCurto = (c.evidenciaGrau ?? 'N/I')
                            .split('(')
                            .first
                            .trim();
                        final corNivel = _corEvidencia(nivelCurto);
                        return Card(
                          color: AppColors.surface,
                          margin: const EdgeInsets.only(bottom: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: const BorderSide(color: AppColors.border),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            title: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    c.nome,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                                Text(
                                  c.id,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontFamily: 'monospace',
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (c.familia != null &&
                                    c.familia!.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    c.familia!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: corNivel.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: corNivel.withValues(alpha: 0.45),
                                    ),
                                  ),
                                  child: Text(
                                    nivelCurto,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: corNivel,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            trailing: const Icon(
                              Icons.chevron_right_rounded,
                              color: AppColors.textMuted,
                            ),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PeptideDbFichaEcra(composto: c),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
