class Fornecedor {
  // O ID é opcional (pode ser nulo) porque um fornecedor
  // novo ainda não terá um ID antes de ser salvo no banco.
  final int? idFornecedor;
  final String cnpj;
  final String nome_social;

  // Construtor da classe
  Fornecedor({
    this.idFornecedor,
    required this.cnpj,
    required this.nome_social,
  });

  /// Converte um objeto Fornecedor em um Map.
  /// Útil para inserir/atualizar dados no banco de dados.
  Map<String, dynamic> toMap() {
    return {
      'id_fornecedor': idFornecedor,
      'cnpj': cnpj,
      'nome_social': nome_social,
    };
  }

  /// Cria um objeto Fornecedor a partir de um Map.
  /// Útil para ler dados vindos do banco de dados.
  factory Fornecedor.fromMap(Map<String, dynamic> map) {
    return Fornecedor(
      idFornecedor: map['id_fornecedor'],
      cnpj: map['cnpj'],
      nome_social: map['nome_social'],
    );
  }
}