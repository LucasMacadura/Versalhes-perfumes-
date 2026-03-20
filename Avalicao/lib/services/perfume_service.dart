import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:versalhes/config.dart';

import 'package:versalhes/models/perfume.dart';
import 'package:versalhes/services/api_exception.dart';

class PerfumeService {
  static Future<List<Perfume>> obterPerfumes(
    String nome,
    List<int> marcas,
    List<int> tipos,
    String ordenacao,
  ) async {
    try {
      final url = Uri.http(Config.urlApi, "perfume/obter-perfumes-avaliacao", {
        "nome": nome,
        "marcas": marcas.join("|"),
        "tipos": tipos.join("|"),
        "ordenacao": ordenacao,
      });

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw ApiException(response.statusCode);
      }

      List<dynamic> dados = jsonDecode(response.body);

      List<Perfume> lista =
          dados.map((item) => Perfume.fromJson(item)).toList();

      return lista;
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }

  static Future<Perfume> obterPerfume(int id) async {
    try {
      final url = Uri.http(Config.urlApi, "perfume/obter-perfume/$id");

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw ApiException(response.statusCode);
      }

      dynamic dados = jsonDecode(response.body);

      Perfume objeto = Perfume.fromJson(dados);

      return objeto;
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }
}
