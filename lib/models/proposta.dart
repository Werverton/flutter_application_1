class Proposta {
    int? idProposta;
    int? idItem;
    double? valor;
    int? id_fornecedor;
    



    Proposta({
        this.idProposta,
        this.idItem,
        this.valor,
    });

  /// Converte um objeto Proposta em um Map.
  Map<String, dynamic> toMap() {
    return {
      'idProposta': idProposta,
      'idItem': idItem,
      'valor': valor,
    };
  }

  /// Cria um objeto Proposta a partir de um Map.
  factory Proposta.fromMap(Map<String, dynamic> map) {
    return Proposta(
      idProposta: map['idProposta'],
      idItem: map['idItem'],
      valor: map['valor'],
    );
  }
}
