import 'package:flutter_application_1/services/crud_service.dart';

import '../../models/fornecedor.dart';

/// Um serviço singleton para gerenciar os dados de fornecedores em memória.
/// Simula um banco de dados para fins de desenvolvimento.
class FornecedorService implements CrudService<Fornecedor> {
  // Instância singleton
  static final FornecedorService _instance = FornecedorService._internal();

  // Construtor factory que retorna a instância singleton
  factory FornecedorService() {
    return _instance;
  }

  // Construtor privado
  FornecedorService._internal();

  // A lista que funcionará como nosso "banco de dados" em memória.
  final List<Fornecedor> _fornecedores = [];
  int _nextId = 1;

  /// Retorna uma cópia da lista de todos os fornecedores.
  @override
  Future<List<Fornecedor>> getAll() async {
    // Simula uma pequena latência de rede
    await Future.delayed(const Duration(milliseconds: 300));
    _fornecedores.sort((a, b) => a.nomeSocial.compareTo(b.nomeSocial));
    return List.from(_fornecedores);
  }

  /// Adiciona um novo fornecedor ou atualiza um existente.
  @override
  Future<void> save(Fornecedor fornecedor) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (fornecedor.idFornecedor == null) {
      // Criar novo (Create)
      final novoFornecedor = Fornecedor(
        idFornecedor: _nextId++,
        cnpj: fornecedor.cnpj,
        nomeSocial: fornecedor.nomeSocial,
      );
      _fornecedores.add(novoFornecedor);
    } else {
      // Atualizar (Update)
      final index = _fornecedores.indexWhere((f) => f.idFornecedor == fornecedor.idFornecedor);
      if (index != -1) {
        _fornecedores[index] = fornecedor;
      }
    }
  }

  /// Deleta um fornecedor pelo ID.
  @override
  Future<void> delete(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _fornecedores.removeWhere((f) => f.idFornecedor == id);
  }
}