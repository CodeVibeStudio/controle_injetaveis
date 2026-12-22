// Ficheiro: lib/utils/lab_interferences_engine.dart
import '../i18n/translations.g.dart';

class InterferenciaExame {
  final String id;
  final List<String> examesAfetadosIds;
  final List<String> marcadoresClinicosIds;
  final String substanciaDetectada;
  final String titulo;
  final String mensagem;

  const InterferenciaExame({
    required this.id,
    required this.examesAfetadosIds,
    required this.marcadoresClinicosIds,
    required this.substanciaDetectada,
    required this.titulo,
    required this.mensagem,
  });
}

class LabInterferencesEngine {
  static String _normalizar(String texto) {
    return texto
        .toLowerCase()
        .replaceAll('á', 'a')
        .replaceAll('à', 'a')
        .replaceAll('â', 'a')
        .replaceAll('ã', 'a')
        .replaceAll('é', 'e')
        .replaceAll('ê', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ô', 'o')
        .replaceAll('õ', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ç', 'c');
  }

  static String? _encontrarTermo(
    List<String> substancias,
    List<String> palavrasChave,
  ) {
    for (final sub in substancias) {
      final norm = _normalizar(sub);
      for (final termo in palavrasChave) {
        if (norm.contains(termo)) return sub;
      }
    }
    return null;
  }

  /// Cruza a lista completa de substâncias ativas (injetáveis + orais/adjuvantes)
  /// e retorna os alertas de interferência laboratorial aplicáveis.
  static List<InterferenciaExame> detectarInterferencias(
    List<String> substanciasAtivas,
  ) {
    if (substanciasAtivas.isEmpty) return [];

    final List<InterferenciaExame> alertas = [];
    final i = t.interferencias;

    // 1. Finasterida / Dutasterida × PSA (redução ~50% / falso negativo)
    final sub5ar = _encontrarTermo(substanciasAtivas, [
      'finasterida',
      'finasteride',
      'dutasterida',
      'dutasteride',
      'avodart',
      'propecia',
      'proscar',
    ]);
    if (sub5ar != null) {
      alertas.add(
        InterferenciaExame(
          id: '5ar_psa',
          examesAfetadosIds: const ['psa'],
          marcadoresClinicosIds: const ['psa_total', 'psa_livre'],
          substanciaDetectada: sub5ar,
          titulo: i.psa_5ar_titulo,
          mensagem: i.psa_5ar_msg(substancia: sub5ar),
        ),
      );
    }

    // 2. Trembolona × Estradiol (E2) por imunoensaio (falso positivo)
    final subTremb = _encontrarTermo(substanciasAtivas, [
      'trembolona',
      'trenbolone',
      'trenbolona',
      'parabolan',
      'trembo',
    ]);
    if (subTremb != null) {
      alertas.add(
        InterferenciaExame(
          id: 'tremb_e2',
          examesAfetadosIds: const ['hormonios_base'],
          marcadoresClinicosIds: const ['estradiol'],
          substanciaDetectada: subTremb,
          titulo: i.tremb_e2_titulo,
          mensagem: i.tremb_e2_msg(substancia: subTremb),
        ),
      );
    }

    // 3. Nandrolona (Deca / NPP) × Testosterona Total por imunoensaio
    final subNandro = _encontrarTermo(substanciasAtivas, [
      'nandrolona',
      'nandrolone',
      'deca',
      'npp',
      'durabolin',
    ]);
    if (subNandro != null) {
      alertas.add(
        InterferenciaExame(
          id: 'nandro_testo',
          examesAfetadosIds: const ['hormonios_base'],
          marcadoresClinicosIds: const ['testosterona_total'],
          substanciaDetectada: subNandro,
          titulo: i.nandro_testo_titulo,
          mensagem: i.nandro_testo_msg(substancia: subNandro),
        ),
      );
    }

    // 4. Biotina × TSH / T4L / Hormônios (ensaios estreptavidina-biotina)
    final subBiotina = _encontrarTermo(substanciasAtivas, [
      'biotina',
      'biotin',
      'vitamina b7',
      'vitamin b7',
    ]);
    if (subBiotina != null) {
      alertas.add(
        InterferenciaExame(
          id: 'biotina_tireoide',
          examesAfetadosIds: const ['hormonios_base'],
          marcadoresClinicosIds: const ['tsh', 't4_livre'],
          substanciaDetectada: subBiotina,
          titulo: i.biotina_titulo,
          mensagem: i.biotina_msg(substancia: subBiotina),
        ),
      );
    }

    // 5. Creatina × Creatinina / TFGe (elevação fisiológica)
    final subCreatina = _encontrarTermo(substanciasAtivas, [
      'creatina',
      'creatine',
    ]);
    if (subCreatina != null) {
      alertas.add(
        InterferenciaExame(
          id: 'creatina_renal',
          examesAfetadosIds: const ['renal', 'cistatina_c'],
          marcadoresClinicosIds: const ['creatinina'],
          substanciaDetectada: subCreatina,
          titulo: i.creatina_titulo,
          mensagem: i.creatina_msg(substancia: subCreatina),
        ),
      );
    }

    // 6. Metformina × Vitamina B12 e Contraste Iodado (Angiotomografia)
    final subMetformina = _encontrarTermo(substanciasAtivas, [
      'metformina',
      'metformin',
      'glifage',
    ]);
    if (subMetformina != null) {
      alertas.add(
        InterferenciaExame(
          id: 'metformina_b12',
          examesAfetadosIds: const ['vitaminas', 'escore_calcio'],
          marcadoresClinicosIds: const ['vitamina_b12'],
          substanciaDetectada: subMetformina,
          titulo: i.metformina_titulo,
          mensagem: i.metformina_msg(substancia: subMetformina),
        ),
      );
    }

    return alertas;
  }

  /// Filtra interferências aplicáveis a um exame específico do Painel de Exames
  static List<InterferenciaExame> paraExame(
    String exameId,
    List<InterferenciaExame> todas,
  ) {
    return todas.where((i) => i.examesAfetadosIds.contains(exameId)).toList();
  }

  /// Filtra interferências aplicáveis a um marcador específico da Evolução Clínica
  static List<InterferenciaExame> paraMarcador(
    String marcadorId,
    List<InterferenciaExame> todas,
  ) {
    return todas
        .where((i) => i.marcadoresClinicosIds.contains(marcadorId))
        .toList();
  }
}
