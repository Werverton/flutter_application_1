// lib/api/postgres_connection.dart
/*import 'package:postgres/postgres.dart';

class PostgresConnection {
  static final PostgresConnection _instance = PostgresConnection._internal();
  factory PostgresConnection() => _instance;

  PostgresConnection._internal();

  Connection? _connection;

  Future<Connection> getConnection() async {
    if (_connection == null || _connection!.isClosed) {
      print("Conectando ao PostgreSQL...");
      _connection = await Connection.open(
        Endpoint(
          host: 'SEU_HOST_AQUI', // ex: localhost ou o IP do seu servidor
          port: 5432,
          database: 'SEU_DATABASE_AQUI',
          username: 'SEU_USUARIO_AQUI',
          password: 'SUA_SENHA_AQUI',
        ),
        settings: const ConnectionSettings(
          sslMode: SslMode.disable, // Use SslMode.require para produção
        ),
      );
      print("Conectado com sucesso!");
    }
    return _connection!;
  }

  void closeConnection() {
    _connection?.close();
    _connection = null;
    print("Conexão com PostgreSQL fechada.");
  }
}
*/