import 'dart:convert';
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

class PeptideDbAssistenteService {
  /// Emulador Android: http://10.0.2.2:3000/api/assistente
  /// Celular físico (mesma rede): http://192.168.x.x:3000/api/assistente
  /// Produção (Vercel): https://seu-projeto.vercel.app/api/assistente
  static const String apiUrl =
      'https://peptidedb-api.vercel.app/api/assistente';

  Stream<String> consultarStream({
    required String pergunta,
    List<String> compostoIds = const [],
  }) async* {
    final token = Supabase.instance.client.auth.currentSession?.accessToken;
    if (token == null) {
      throw Exception('Sessão expirada. Faça login novamente.');
    }

    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 20);

    try {
      final request = await client.postUrl(Uri.parse(apiUrl));
      request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');

      request.add(
        utf8.encode(
          jsonEncode({'pergunta': pergunta.trim(), 'compostoIds': compostoIds}),
        ),
      );

      final response = await request.close();

      if (response.statusCode != 200) {
        final erroTexto = await response.transform(utf8.decoder).join();
        throw Exception(
          erroTexto.isNotEmpty
              ? erroTexto
              : 'Erro HTTP ${response.statusCode} ao consultar o assistente.',
        );
      }

      await for (final chunk in response.transform(utf8.decoder)) {
        yield chunk;
      }
    } finally {
      client.close();
    }
  }
}
