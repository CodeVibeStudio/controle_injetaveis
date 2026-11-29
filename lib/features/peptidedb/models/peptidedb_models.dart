class Composto {
  final String id;
  final String nome;
  final String? familia;
  final List<String> categorias;
  final String? sigla;
  final String? cas;
  final String? formula;
  final String? massa;
  final String? evidenciaGrau;
  final String? regulatorio;
  final List<String> tags;
  final List<String> componentes;
  final Map<String, Map<String, String>> secoes;
  final String? versaoDado;

  Composto({
    required this.id,
    required this.nome,
    this.familia,
    required this.categorias,
    this.sigla,
    this.cas,
    this.formula,
    this.massa,
    this.evidenciaGrau,
    this.regulatorio,
    required this.tags,
    required this.componentes,
    required this.secoes,
    this.versaoDado,
  });

  factory Composto.fromMap(Map<String, dynamic> map) {
    final rawSecoes = map['secoes'] as Map<String, dynamic>? ?? {};
    final parsedSecoes = <String, Map<String, String>>{};
    rawSecoes.forEach((aba, campos) {
      if (campos is Map) {
        parsedSecoes[aba] = campos.map(
          (k, v) => MapEntry(k.toString(), v?.toString() ?? ''),
        );
      }
    });

    return Composto(
      id: map['id'].toString(),
      nome: map['nome'].toString(),
      familia: map['familia']?.toString(),
      categorias: List<String>.from(map['categorias'] ?? []),
      sigla: map['sigla']?.toString(),
      cas: map['cas']?.toString(),
      formula: map['formula']?.toString(),
      massa: map['massa']?.toString(),
      evidenciaGrau: map['evidencia_grau']?.toString(),
      regulatorio: map['regulatorio']?.toString(),
      tags: List<String>.from(map['tags'] ?? []),
      componentes: List<String>.from(map['componentes'] ?? []),
      secoes: parsedSecoes,
      versaoDado: map['versao_dado']?.toString(),
    );
  }
}

class ProtocoloPPP {
  final int id;
  final String? vial;
  final String? dose;
  final String? frequencia;
  final String? via;
  final String? notas;

  ProtocoloPPP({
    required this.id,
    this.vial,
    this.dose,
    this.frequencia,
    this.via,
    this.notas,
  });

  factory ProtocoloPPP.fromMap(Map<String, dynamic> map) {
    return ProtocoloPPP(
      id: (map['id'] as num).toInt(),
      vial: map['vial']?.toString(),
      dose: map['dose']?.toString(),
      frequencia: map['frequencia']?.toString(),
      via: map['via']?.toString(),
      notas: map['notas']?.toString(),
    );
  }
}

class GuiaReconstituicao {
  final String textoOriginalEn;
  final String? textoPt;
  final String? textoEs;
  final int? validadeDias;
  final String? fonte;

  GuiaReconstituicao({
    required this.textoOriginalEn,
    this.textoPt,
    this.textoEs,
    this.validadeDias,
    this.fonte,
  });

  String textoParaIdioma(String codigoIdioma) {
    final lang = codigoIdioma.toLowerCase();
    if (lang.startsWith('pt') && (textoPt?.trim().isNotEmpty ?? false)) {
      return textoPt!;
    }
    if (lang.startsWith('es') && (textoEs?.trim().isNotEmpty ?? false)) {
      return textoEs!;
    }
    return textoOriginalEn;
  }

  factory GuiaReconstituicao.fromMap(Map<String, dynamic> map) {
    return GuiaReconstituicao(
      textoOriginalEn: map['texto_original_en']?.toString() ?? '',
      textoPt: map['texto_pt']?.toString(),
      textoEs: map['texto_es']?.toString(),
      validadeDias: (map['validade_dias'] as num?)?.toInt(),
      fonte: map['fonte']?.toString(),
    );
  }
}

class RegraInteracao {
  final int id;
  final String tipo;
  final List<String> tagsEnvolvidas;
  final String severidade; // 'ALTO' | 'MÉDIO' | 'INFORMAÇÃO'
  final String titulo;
  final String descricao;
  final String fonte;
  final String statusRevisao;

  RegraInteracao({
    required this.id,
    required this.tipo,
    required this.tagsEnvolvidas,
    required this.severidade,
    required this.titulo,
    required this.descricao,
    required this.fonte,
    required this.statusRevisao,
  });

  factory RegraInteracao.fromMap(Map<String, dynamic> map) {
    return RegraInteracao(
      id: (map['id'] as num).toInt(),
      tipo: map['tipo']?.toString() ?? '',
      tagsEnvolvidas: List<String>.from(map['tags_envolvidas'] ?? []),
      severidade: map['severidade']?.toString() ?? 'INFORMAÇÃO',
      titulo: map['titulo']?.toString() ?? '',
      descricao: map['descricao']?.toString() ?? '',
      fonte: map['fonte']?.toString() ?? '',
      statusRevisao: map['status_revisao']?.toString() ?? 'pendente',
    );
  }
}

class PerfilProfissional {
  final String userId;
  final String? conselho;
  final String? uf;
  final String? numeroRegistro;
  final String statusVerificacao; // 'pendente' | 'verificado'

  PerfilProfissional({
    required this.userId,
    this.conselho,
    this.uf,
    this.numeroRegistro,
    required this.statusVerificacao,
  });

  bool get isVerificado => statusVerificacao == 'verificado';

  factory PerfilProfissional.fromMap(Map<String, dynamic> map) {
    return PerfilProfissional(
      userId: (map['user_id'] ?? map['id']).toString(),
      conselho: map['conselho']?.toString(),
      uf: map['uf']?.toString(),
      numeroRegistro: map['numero_registro']?.toString(),
      statusVerificacao: map['status_verificacao']?.toString() ?? 'pendente',
    );
  }
}
