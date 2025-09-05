import 'package:flutter/material.dart';
import '../../models/fornecedor.dart';
import 'fornecedor_form_screen.dart';
import '../../services/impl/fornecedor_service.dart';

class FornecedorListScreen extends StatefulWidget {
  const FornecedorListScreen({super.key});

  @override
  State<FornecedorListScreen> createState() => _FornecedorListScreenState();
}

class _FornecedorListScreenState extends State<FornecedorListScreen> {
  late Future<List<Fornecedor>> _fornecedoresFuture;
  final _fornecedorService = FornecedorService();

  @override
  void initState() {
    super.initState();
    _fornecedoresFuture = _fetchFornecedores();
  }

  Future<List<Fornecedor>> _fetchFornecedores() async {
    return _fornecedorService.getAll();
  }

  void _refreshList() {
    setState(() {
      _fornecedoresFuture = _fetchFornecedores();
    });
  }

  void _deleteFornecedor(int id) async {
    try {
      await _fornecedorService.delete(id);
      if (!mounted) return; // Verifica se o widget ainda está na árvore.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Fornecedor excluído com sucesso!'), backgroundColor: Colors.green),
      );
      _refreshList();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao excluir fornecedor: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fornecedores'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder<List<Fornecedor>>(
        future: _fornecedoresFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Nenhum fornecedor encontrado.'));
          }

          final fornecedores = snapshot.data!;
          return RefreshIndicator(
            onRefresh: () async => _refreshList(),
            child: ListView.builder(
              itemCount: fornecedores.length,
              itemBuilder: (context, index) {
                final fornecedor = fornecedores[index];
                return ListTile(
                  title: Text(fornecedor.nomeSocial),
                  subtitle: Text(fornecedor.cnpj),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () => _navigateToForm(fornecedor: fornecedor),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          // Adiciona um diálogo de confirmação
                          _showDeleteConfirmationDialog(fornecedor);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToForm(),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _navigateToForm({Fornecedor? fornecedor}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FornecedorFormScreen(fornecedor: fornecedor)),
    );
    // Após retornar do formulário, atualiza a lista
    _refreshList();
  }

  void _showDeleteConfirmationDialog(Fornecedor fornecedor) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmar Exclusão'),
          content: Text('Tem certeza que deseja excluir "${fornecedor.nomeSocial}"?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Excluir', style: TextStyle(color: Colors.red)),
              onPressed: () {
                Navigator.of(context).pop();
                _deleteFornecedor(fornecedor.idFornecedor!);
              },
            ),
          ],
        );
      },
    );
  }
}