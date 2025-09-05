class Marca {
  final int? idMarca;
  // O campo 'fornecedor' será um int representando o id_fornecedor
  final int idFornecedor;

  Marca({
    this.idMarca,
    required this.idFornecedor,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_marca': idMarca,
      'id_fornecedor': idFornecedor,
    };
  }

  factory Marca.fromMap(Map<String, dynamic> map) {
    return Marca(
      idMarca: map['id_marca'],
      idFornecedor: map['id_fornecedor'],
    );
  }
}