class Pregao {
    int? idPregao;
    String descricao;
    int numero;
    int ano;
    String uorg;

    Pregao({
        this.idPregao,
        required this.descricao,
        required this.numero,
        required this.ano,
        required this.uorg,
    });

  /// Converte um objeto Pregao em um Map.
  Map<String, dynamic> toMap() {
    return {
      'idPregao': idPregao,
      'descricao': descricao,
      'numero': numero,
      'ano': ano,
      'uorg': uorg,
    };
  }

  /// Cria um objeto Pregao a partir de um Map.
  factory Pregao.fromMap(Map<String, dynamic> map) {
    return Pregao(
      idPregao: map['idPregao'],
      descricao: map['descricao'],
      numero: map['numero'],
      ano: map['ano'],
      uorg: map['uorg'],
    );
  }
}
