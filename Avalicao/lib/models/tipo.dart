class Tipo {
  final int id;
  final String nome;

  Tipo({required this.id, required this.nome});

  factory Tipo.fromJson(Map<String, dynamic> json) {
    return Tipo(id: json['id'], nome: json['nome']);
  }
}
