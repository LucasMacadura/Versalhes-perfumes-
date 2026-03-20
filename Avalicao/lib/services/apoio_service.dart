import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:versalhes/config.dart';

import 'package:versalhes/models/marca.dart';
import 'package:versalhes/models/tipo.dart';
import 'package:versalhes/services/api_exception.dart';

class ApoioService {
  static Future<List<Marca>> obterMarcas() async {
    try {
      final url = Uri.http(Config.urlApi, "apoio/obter-marcas");

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw ApiException(response.statusCode);
      }

      List<dynamic> dados = jsonDecode(response.body);

      List<Marca> lista = dados.map((e) => Marca.fromJson(e)).toList();

      return lista;
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }

  static Future<List<Tipo>> obterTipos() async {
    try {
      final url = Uri.http(Config.urlApi, "apoio/obter-tipos");

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw ApiException(response.statusCode);
      }

      List<dynamic> dados = jsonDecode(response.body);

      List<Tipo> lista = dados.map((e) => Tipo.fromJson(e)).toList();

      return lista;
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }
}
