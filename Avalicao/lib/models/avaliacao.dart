class Avaliacao {
  final int id;
  final int perfumeId;
  final String perfume;
  final String cliente;
  final String descricao;
  final int avaliacao;

  Avaliacao({
    required this.id,
    required this.perfumeId,
    required this.perfume,
    required this.cliente,
    required this.descricao,
    required this.avaliacao,
  });

  factory Avaliacao.fromJson(Map<String, dynamic> json) {
    return Avaliacao(
      id: json['id'],
      perfumeId: json['perfumeId'],
      perfume: json['perfume'],
      cliente: json['cliente'],
      descricao: json['descricao'],
      avaliacao: json['avaliacao'],
    );
  }
}
