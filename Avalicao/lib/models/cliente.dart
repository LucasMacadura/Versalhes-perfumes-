import 'package:intl/intl.dart';

class Cliente {
  final String cpf;
  final String nome;
  final String dataNascimento;
  final String sexo;
  final String telefone;
  final String email;
  final String senha;

  Cliente({
    required this.cpf,
    required this.nome,
    required this.dataNascimento,
    required this.sexo,
    required this.telefone,
    required this.email,
    required this.senha,
  });

  factory Cliente.fromJson(Map<String, dynamic> json) {
    return Cliente(
      cpf: json['cpf'],
      nome: json['nome'],
      dataNascimento: fromDatetime(json['dataNascimento']),
      sexo: json['sexo'],
      telefone: json['telefone'],
      email: json['email'],
      senha: json['senha'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "cpf": cpf,
      "nome": nome,
      "dataNascimento": toDatetime(dataNascimento).toIso8601String(),
      "sexo": sexo,
      "telefone": telefone,
      "email": email,
      "senha": senha,
    };
  }

  DateTime toDatetime(String texto) {
    try {
      DateFormat formato = DateFormat("yyyy-MM-dd");
      return formato.parse(texto);
    } on Exception {
      return DateTime.now();
    }
  }

  static String fromDatetime(dynamic original) {
    return DateFormat("dd/MM/yyyy").format(DateTime.parse(original));
  }
}
