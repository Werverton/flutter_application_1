class Produto {
  final int? id_produto;
  final String descricao;
  // Por enquanto, id_marca será um int. Futuramente, poderá ser um objeto Marca.
  final int id_marca;

  Produto({
    this.id_produto,
    required this.descricao,
    required this.id_marca,
  });

  /// Converte um objeto Produto em um Map.
  Map<String, dynamic> toMap() {
    return {
      'id_produto': id_produto,
      'descricao': descricao,
      'id_marca': id_marca,
    };
  }

  /// Cria um objeto Produto a partir de um Map.
  factory Produto.fromMap(Map<String, dynamic> map) {
    return Produto(
      id_produto: map['id_produto'],
      descricao: map['descricao'],
      id_marca: map['id_marca'],
    );
  }
}