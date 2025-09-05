class Produto {
  final int? idProduto;
  final String descricao;
  // Por enquanto, id_marca será um int. Futuramente, poderá ser um objeto Marca.
  final int idMarca;

  Produto({
    this.idProduto,
    required this.descricao,
    required this.idMarca,
  });

  /// Converte um objeto Produto em um Map.
  Map<String, dynamic> toMap() {
    return {
      'id_produto': idProduto,
      'descricao': descricao,
      'id_marca': idMarca,
    };
  }

  /// Cria um objeto Produto a partir de um Map.
  factory Produto.fromMap(Map<String, dynamic> map) {
    return Produto(
      idProduto: map['id_produto'],
      descricao: map['descricao'],
      idMarca: map['id_marca'],
    );
  }
}