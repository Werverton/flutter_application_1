class Marca {
  final int? id_marca;
  // O campo 'fornecedor' será um int representando o id_fornecedor
  final int id_fornecedor;

  Marca({
    this.id_marca,
    required this.id_fornecedor,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_marca': id_marca,
      'id_fornecedor': id_fornecedor,
    };
  }

  factory Marca.fromMap(Map<String, dynamic> map) {
    return Marca(
      id_marca: map['id_marca'],
      id_fornecedor: map['id_fornecedor'],
    );
  }
}