class Item {
    int? idItem;
    int idProduto;
    int idPregao;

    Item({
        this.idItem,
        required this.idProduto,
        required this.idPregao,
    });


  
  /// Converte um objeto Item em um Map.
  Map<String, dynamic> toMap() {
    return {
      'idItem': idItem,
      'idProduto': idProduto,
      'idPregao': idPregao,
    };
  }

  /// Cria um objeto Item a partir de um Map.
  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      idItem: map['idItem'],
      idProduto: map['idProduto'],
      idPregao: map['idPregao'],
    );
  }
}

