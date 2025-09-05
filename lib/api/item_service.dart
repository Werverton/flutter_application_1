import 'package:flutter_application_1/models/item.dart';

/// Um serviço singleton para gerenciar os dados de itens em memória.
/// Simula um banco de dados para fins de desenvolvimento.
class ItemService {
  // Instância singleton
  static final ItemService _instance = ItemService._internal();

  // Construtor factory que retorna a instância singleton
  factory ItemService() {
    return _instance;
  }

  // Construtor privado
  ItemService._internal();

  // A lista que funcionará como nosso "banco de dados" em memória.
  final List<Item> _items = [];
  int _nextId = 1;

  /// Retorna uma cópia da lista de todos os fornecedores.
  Future<List<Item>> getAll() async {
    // Simula uma pequena latência de rede
    await Future.delayed(const Duration(milliseconds: 300));
    _items.sort((a, b) => a.idProduto.compareTo(b.idProduto));
    return List.from(_items);
  }

  /// Adiciona um novo item ou atualiza um existente.
  Future<void> save(Item item) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (item.idItem == null) {
      // Criar novo (Create)
      final novoItem = Item(
        idItem: _nextId++,
        idProduto: item.idProduto,
        idPregao: item.idPregao,
      );
      _items.add(novoItem);
    } else {
      // Atualizar (Update)
      final index = _items.indexWhere((f) => f.idItem == item.idItem);
      if (index != -1) {
        _items[index] = item;
      }
    }
  }

  /// Deleta um fornecedor pelo ID.
  Future<void> delete(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _items.removeWhere((f) => f.idItem == id);
  }
}