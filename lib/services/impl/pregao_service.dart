
import 'package:flutter_application_1/models/pregao.dart';
import 'package:flutter_application_1/services/crud_service.dart';
class PregaoService implements CrudService<Pregao> {
  static final PregaoService _instance = PregaoService._internal();
  factory PregaoService() => _instance;
  PregaoService._internal();

  final List<Pregao> _pregoes = [];
  int _nextId = 1;

  @override
  Future<List<Pregao>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_pregoes);
  }

  @override
  Future<void> save(Pregao pregao) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (pregao.idPregao == null) {
      final novoPregao = Pregao(
        idPregao: _nextId++,
        descricao: pregao.descricao,
        numero: pregao.numero,
        ano: pregao.ano,
        uorg: pregao.uorg,
      );
      _pregoes.add(novoPregao);
    } else {
      final index = _pregoes.indexWhere((p) => p.idPregao == pregao.idPregao);
      if (index != -1) {
        _pregoes[index] = pregao;
      }
    }
  }
  
  @override
  Future<void> delete(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _pregoes.removeWhere((p) => p.idPregao == id);
  }

}
