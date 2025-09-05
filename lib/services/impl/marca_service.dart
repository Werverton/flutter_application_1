import 'package:flutter_application_1/services/crud_service.dart';

import '../../models/marca.dart';

class MarcaService implements CrudService<Marca> {
  static final MarcaService _instance = MarcaService._internal();
  factory MarcaService() => _instance;
  MarcaService._internal();

  final List<Marca> _marcas = [];
  int _nextId = 1;
  
  @override
  Future<List<Marca>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_marcas);
  }

  @override
  Future<void> save(Marca marca) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (marca.idMarca == null) {
      final novaMarca = Marca(
        idMarca: _nextId++,
        idFornecedor: marca.idFornecedor,
      );
      _marcas.add(novaMarca);
    } else {
      final index = _marcas.indexWhere((m) => m.idMarca == marca.idMarca);
      if (index != -1) {
        _marcas[index] = marca;
      }
    }
  }

  @override
  Future<void> delete(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _marcas.removeWhere((m) => m.idMarca == id);
  }
}