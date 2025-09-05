class Proposta {
    int? idProposta;
    int idItem;
    double valor;
    int idFornecedor;
    DateTime dataSubmissao = DateTime.now();

    Proposta({
        this.idProposta,
        required this.idItem,
        required this.valor,
        required this.idFornecedor,
        required this.dataSubmissao,
    });

  /// Converte um objeto Proposta em um Map.
  Map<String, dynamic> toMap() {
    return {
      'idProposta': idProposta,
      'idItem': idItem,
      'valor': valor,
      'idFornecedor': idFornecedor,
      'dataSubmissao': dataSubmissao,
    };
  }

  /// Cria um objeto Proposta a partir de um Map.
  factory Proposta.fromMap(Map<String, dynamic> map) {
    return Proposta(
      idProposta: map['idProposta'],
      idItem: map['idItem'],
      valor: map['valor'],
      idFornecedor: map['idFornecedor'],
      dataSubmissao: DateTime.parse(map['dataSubmissao']),
    );
  }
}
