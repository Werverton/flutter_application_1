import '../models/produto.dart';

/// Serviço singleton para gerenciar dados de produtos em memória.
class ProdutoService {
  static final ProdutoService _instance = ProdutoService._internal();
  factory ProdutoService() => _instance;
  ProdutoService._internal();

  final List<Produto> _produtos = [];
  int _nextId = 1;

  /// Retorna uma cópia da lista de todos os produtos.
  Future<List<Produto>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _produtos.sort((a, b) => a.descricao.compareTo(b.descricao));
    return List.from(_produtos);
  }

  /// Adiciona um novo produto ou atualiza um existente.
  Future<void> save(Produto produto) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (produto.id_produto == null) {
      // Criar novo
      final novoProduto = Produto(
        id_produto: _nextId++,
        descricao: produto.descricao,
        id_marca: produto.id_marca,
      );
      _produtos.add(novoProduto);
    } else {
      // Atualizar
      final index = _produtos.indexWhere((p) => p.id_produto == produto.id_produto);
      if (index != -1) {
        _produtos[index] = produto;
      }
    }
  }

  /// Deleta um produto pelo ID.
  Future<void> delete(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _produtos.removeWhere((p) => p.id_produto == id);
  }
}