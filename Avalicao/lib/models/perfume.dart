import 'package:versalhes/models/marca.dart';
import 'package:versalhes/models/tipo.dart';

class Perfume {
  final int id;
  final String nome;
  final String descricao;
  final Tipo tipo;
  final Marca marca;
  final int mediaAvaliacao;

  Perfume({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.tipo,
    required this.marca,
    required this.mediaAvaliacao,
  });

  factory Perfume.fromJson(Map<String, dynamic> json) {
    return Perfume(
      id: json['id'],
      nome: json['nome'],
      descricao: json['descricao'],
      tipo: Tipo.fromJson(json["tipo"]),
      marca: Marca.fromJson(json['marca']),
      mediaAvaliacao: json['mediaAvaliacao'],
    );
  }
}
