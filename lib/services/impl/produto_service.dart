import 'package:flutter_application_1/services/crud_service.dart';

import '../../models/produto.dart';

/// Serviço singleton para gerenciar dados de produtos em memória.
class ProdutoService implements CrudService<Produto> {
  static final ProdutoService _instance = ProdutoService._internal();
  factory ProdutoService() => _instance;
  ProdutoService._internal();

  final List<Produto> _produtos = [];
  int _nextId = 1;

  /// Retorna uma cópia da lista de todos os produtos.
  @override
  Future<List<Produto>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _produtos.sort((a, b) => a.descricao.compareTo(b.descricao));
    return List.from(_produtos);
  }

  /// Adiciona um novo produto ou atualiza um existente.
  @override
  Future<void> save(Produto produto) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (produto.idProduto == null) {
      // Criar novo
      final novoProduto = Produto(
        idProduto: _nextId++,
        descricao: produto.descricao,
        idMarca: produto.idMarca,
      );
      _produtos.add(novoProduto);
    } else {
      // Atualizar
      final index = _produtos.indexWhere((p) => p.idProduto == produto.idProduto);
      if (index != -1) {
        _produtos[index] = produto;
      }
    }
  }

  /// Deleta um produto pelo ID.
  @override
  Future<void> delete(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _produtos.removeWhere((p) => p.idProduto == id);
  }
}