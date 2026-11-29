import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/peptidedb_models.dart';

class PeptideDbService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Verifica o status profissional do usuário logado.
  /// Ponto central para futura integração com assinatura/Google Play Billing.
  Future<PerfilProfissional?> obterPerfilProfissional() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return null;

    final res = await _supabase
        .from('usuarios_profissionais')
        .select()
        .eq('user_id', userId)
        .maybeSingle();

    if (res == null) return null;
    return PerfilProfissional.fromMap(res);
  }

  /// Registra ou atualiza solicitação de verificação profissional.
  Future<void> solicitarVerificacao({
    required String conselho,
    required String uf,
    required String numeroRegistro,
  }) async {
    final userId = _supabase.auth.currentUser!.id;
    await _supabase.from('usuarios_profissionais').upsert({
      'user_id': userId,
      'conselho': conselho,
      'uf': uf.toUpperCase(),
      'numero_registro': numeroRegistro.trim(),
      'status_verificacao': 'pendente',
    });
  }

  /// Carrega os 117 compostos ordenados por ID.
  Future<List<Composto>> listarCompostos() async {
    final res = await _supabase
        .from('compostos')
        .select(
          'id, nome, familia, categorias, sigla, cas, formula, massa, '
          'evidencia_grau, regulatorio, tags, componentes, secoes, versao_dado',
        )
        .order('id');

    return (res as List)
        .map((e) => Composto.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Carrega guia de reconstituição e protocolos PPP de um composto.
  Future<({GuiaReconstituicao? guia, List<ProtocoloPPP> protocolos})>
  obterDetalhesComposto(String compostoId) async {
    final guiaMap = await _supabase
        .from('guia_reconstituicao')
        .select('texto_original_en, texto_pt, texto_es, validade_dias, fonte')
        .eq('composto_id', compostoId)
        .maybeSingle();

    final protList = await _supabase
        .from('protocolos_ppp')
        .select('id, vial, dose, frequencia, via, notas')
        .eq('composto_id', compostoId);

    return (
      guia: guiaMap != null ? GuiaReconstituicao.fromMap(guiaMap) : null,
      protocolos: protList
          .map((e) => ProtocoloPPP.fromMap(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

  /// Carrega as 13 regras determinísticas de interação.
  Future<List<RegraInteracao>> listarRegrasInteracao() async {
    final res = await _supabase.from('regras_interacao').select('*');
    return (res as List)
        .map((e) => RegraInteracao.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Envia reporte de erro/sugestão para a tabela de governança.
  Future<void> enviarSugestaoCorrecao({
    String? compostoId,
    required String mensagem,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    await _supabase.from('sugestoes_correcao').insert({
      'user_id': userId,
      'composto_id': compostoId,
      'mensagem': mensagem.trim(),
    });
  }
}
