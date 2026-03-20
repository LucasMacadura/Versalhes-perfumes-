class TopicoAjuda {
  final String titulo;
  final String descricao;

  TopicoAjuda({required this.titulo, required this.descricao});

  factory TopicoAjuda.fromJson(Map<String, dynamic> json) {
    return TopicoAjuda(titulo: json['titulo'], descricao: json['descricao']);
  }
}
