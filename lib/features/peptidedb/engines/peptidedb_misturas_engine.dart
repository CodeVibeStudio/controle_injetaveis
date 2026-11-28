import '../models/peptidedb_models.dart';

class PeptideDbMisturasEngine {
  static List<RegraInteracao> avaliar({
    required List<Composto> selecionados,
    required List<RegraInteracao> regras,
  }) {
    if (selecionados.isEmpty) return [];

    final tagCount = <String, int>{};
    final ativosIds = <String>[];

    for (final c in selecionados) {
      for (final tag in c.tags) {
        tagCount[tag] = (tagCount[tag] ?? 0) + 1;
      }
      if (c.componentes.isNotEmpty) {
        ativosIds.addAll(c.componentes);
      } else {
        ativosIds.add(c.id);
      }
    }

    final temDuplicado = ativosIds.toSet().length < ativosIds.length;
    final regexEvidenciaBaixa = RegExp(r'Nível [CDE]', caseSensitive: false);
    final temEvidenciaBaixa = selecionados.any(
      (c) => regexEvidenciaBaixa.hasMatch(c.evidenciaGrau ?? ''),
    );

    final encontrados = <RegraInteracao>[];

    for (final r in regras) {
      final tags = r.tagsEnvolvidas;
      var disparou = false;

      switch (r.tipo) {
        case 'duplicado':
          disparou = temDuplicado;
          break;
        case 'evidencia_baixa':
          disparou = temEvidenciaBaixa;
          break;
        case 'multi_frasco':
          disparou = selecionados.length >= 2;
          break;
        case 'tag_min_1':
          disparou = tags.any((t) => (tagCount[t] ?? 0) >= 1);
          break;
        case 'tag_min_2':
          disparou = tags.any((t) => (tagCount[t] ?? 0) >= 2);
          break;
        case 'tags_ambas':
          disparou = tags.isNotEmpty &&
              tags.every((t) => (tagCount[t] ?? 0) >= 1);
          break;
        case 'tags_combo_igf_gh':
          final temIgf = (tagCount['igf'] ?? 0) >= 1;
          final temGhOuSec = (tagCount['gh'] ?? 0) +
                  (tagCount['ghrh'] ?? 0) +
                  (tagCount['ghrp'] ?? 0) >=
              1;
          disparou = temIgf && temGhOuSec;
          break;
      }

      if (disparou) encontrados.add(r);
    }

    int pesoSeveridade(String sev) {
      if (sev == 'ALTO') return 0;
      if (sev == 'MÉDIO') return 1;
      return 2;
    }

    encontrados.sort(
      (a, b) => pesoSeveridade(a.severidade).compareTo(
        pesoSeveridade(b.severidade),
      ),
    );

    return encontrados;
  }
}