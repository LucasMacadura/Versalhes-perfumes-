import 'dart:convert';

import 'package:flutter/services.dart';

import 'package:versalhes/models/topico_ajuda.dart';

class AjudaService {
  static Future<List<TopicoAjuda>> obterTopicosAjuda() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/json/topicos_ajuda.json',
      );

      List<dynamic> dados = jsonDecode(response);

      List<TopicoAjuda> lista =
          dados.map((e) => TopicoAjuda.fromJson(e)).toList();

      return lista;
    } catch (erro) {
      rethrow;
    }
  }
}
