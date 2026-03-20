import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:versalhes/config.dart';

import 'package:versalhes/models/cliente.dart';

import 'package:versalhes/services/api_exception.dart';

class ClienteService {
  static Future<void> incluirCliente(Cliente cliente) async {
    try {
      final url = Uri.http(Config.urlApi, "cliente/incluir-cliente");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(cliente.toJson()),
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

  static Future<Cliente> obterCliente(String token) async {
    try {
      final url = Uri.http(Config.urlApi, "cliente/obter-cliente");

      final response = await http.get(
        url,
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode != 200) {
        throw ApiException(response.statusCode);
      }

      dynamic dados = jsonDecode(response.body);

      Cliente objeto = Cliente.fromJson(dados);

      return objeto;
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }

  static Future<void> alterarCliente(String token, Cliente cliente) async {
    try {
      final url = Uri.http(Config.urlApi, "cliente/alterar-cliente");

      final response = await http.put(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: jsonEncode(cliente.toJson()),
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

  static Future<String> validarCliente(String email, String senha) async {
    try {
      final url = Uri.http(Config.urlApi, "cliente/validar-cliente");

      final response = await http.get(
        url,
        headers: {"email": email, "senha": senha},
      );

      if (response.statusCode != 200) {
        throw ApiException(response.statusCode);
      }

      return response.body;
    } on ApiException {
      rethrow;
    } on Exception {
      throw ApiException(500);
    }
  }

  static Future<void> solicitarRecuperacaoSenha(String email) async {
    try {
      final url = Uri.http(
        Config.urlApi,
        "cliente/solicitar-recuperacao-senha",
      );

      final Map<String, dynamic> dados = {"email": email};

      final response = await http.patch(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(dados),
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
