class Remedio {
  int id;
  String nome;
  String imagem;
  String descricao;
  double preco;

  Remedio({
    required this.id,
    required this.nome,
    required this.imagem,
    required this.descricao,
    required this.preco,
  });

  factory Remedio.fromMap(Map<String, dynamic> map) {
    return Remedio(
      id: map["id"],
      nome: map["nome"],
      imagem: map["imagem"],
      descricao: map["descricao"],
      preco: map["preco"],
    );
  }
}