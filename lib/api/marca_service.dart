import '../models/marca.dart';

class MarcaService {
  static final MarcaService _instance = MarcaService._internal();
  factory MarcaService() => _instance;
  MarcaService._internal();

  final List<Marca> _marcas = [];
  int _nextId = 1;

  Future<List<Marca>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_marcas);
  }

  Future<void> save(Marca marca) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (marca.id_marca == null) {
      final novaMarca = Marca(
        id_marca: _nextId++,
        id_fornecedor: marca.id_fornecedor,
      );
      _marcas.add(novaMarca);
    } else {
      final index = _marcas.indexWhere((m) => m.id_marca == marca.id_marca);
      if (index != -1) {
        _marcas[index] = marca;
      }
    }
  }

  Future<void> delete(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _marcas.removeWhere((m) => m.id_marca == id);
  }
}