/// Define um contrato para serviços que implementam operações CRUD.
///
/// O tipo genérico [T] representa o modelo de dados que o serviço gerencia.
abstract class CrudService<T> {
  /// Retorna todos os itens do tipo [T].
  Future<List<T>> getAll();

  /// Salva (cria ou atualiza) um item do tipo [T].
  Future<void> save(T model);

  /// Deleta um item pelo seu [id].
  Future<void> delete(int id);
}