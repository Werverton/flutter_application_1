

import 'package:flutter_application_1/models/proposta.dart';
import 'package:flutter_application_1/services/crud_service.dart';

class PropostaService implements CrudService<Proposta> {
  
  static final PropostaService _instance = PropostaService._internal();
  factory PropostaService() => _instance;
  PropostaService._internal();

  final List<Proposta> _propostas = [];
  int _nextId = 1;
  
  @override
  Future<void> delete(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _propostas.removeWhere((proposta) => proposta.idProposta == id);
  }

  @override
  Future<List<Proposta>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return Future.value(_propostas);

  }

  @override
  Future<void> save(Proposta model) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (model.idProposta == null) {
      final novaProposta = Proposta(
        idProposta: _nextId++,
        idItem: model.idItem,
        valor: model.valor,
        idFornecedor: model.idFornecedor,
        dataSubmissao: model.dataSubmissao,
      );
      _propostas.add(novaProposta);
    } else {
      final index = _propostas.indexWhere((p) => p.idProposta == model.idProposta);
      if (index != -1) {
        _propostas[index] = model;
      }
    }
    
  }
}
  