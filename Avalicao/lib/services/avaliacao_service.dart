import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:versalhes/config.dart';

import 'package:versalhes/models/avaliacao.dart';
import 'package:versalhes/services/api_exception.dart';

class AvaliacaoService {
  static Future<List<Avaliacao>> obterAvaliacoesPerfume(int perfumeId) async {
    try {
      final url = Uri.http(
        Config.urlApi,
        "avaliacao/obter-avaliacoes-perfume/$perfumeId",
      );

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw ApiException(response.statusCode);
      }

      List<dynamic> dados = jsonDecode(response.body);

      List<Avaliacao> lista =
          dados.map((item) => Avaliacao.fromJson(item)).toList();

      return lista;
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }

  static Future<List<Avaliacao>> obterAvaliacoesCliente(String token) async {
    try {
      final url = Uri.http(Config.urlApi, "avaliacao/obter-avaliacoes-cliente");

      final response = await http.get(
        url,
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode != 200) {
        throw ApiException(response.statusCode);
      }

      List<dynamic> dados = jsonDecode(response.body);

      List<Avaliacao> lista =
          dados.map((item) => Avaliacao.fromJson(item)).toList();

      return lista;
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }

  static Future<void> incluirAvaliacao(
    String token,
    int perfumeId,
    String descricao,
    int pontuacao,
  ) async {
    try {
      final url = Uri.http(Config.urlApi, "avaliacao/incluir-avaliacao");

      final Map<String, dynamic> dados = {
        "perfumeId": perfumeId,
        "descricao": descricao,
        "pontuacao": pontuacao,
      };

      final response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: jsonEncode(dados),
      );

      if (response.statusCode != 201) {
        throw ApiException(response.statusCode);
      }
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }

  static Future<void> excluirAvaliacao(String token, int id) async {
    try {
      final url = Uri.http(Config.urlApi, "avaliacao/excluir-avaliacao/$id");

      final response = await http.delete(
        url,
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode != 200) {
        throw ApiException(response.statusCode);
      }
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }
}
