
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/pregao.dart';
import 'package:flutter_application_1/screens/pregao/pregao_form_screen.dart';
import 'package:flutter_application_1/services/impl/pregao_service.dart';

class PregaoListScreen extends StatefulWidget{
  const PregaoListScreen({super.key});

  @override
  State<PregaoListScreen> createState() => _PregaoListScreenState();
}

class _PregaoListScreenState extends State<PregaoListScreen> {
  late Future<List<Pregao>> _pregoesFuture;
  final _pregaoService = PregaoService();

  @override
  void initState() {
    super.initState();
    _pregoesFuture = _fetchPregoes();
  }

  Future<List<Pregao>> _fetchPregoes() async {
    return await _pregaoService.getAll();
  }

  void _refreshList() {
    setState(() {
      _pregoesFuture = _pregaoService.getAll();
    });
  }
  void _navigateToForm({Pregao? pregao}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PregaoFormScreen(pregao: pregao)),
    );
    // Após retornar do formulário, atualiza a lista
    _refreshList();
  }

  void _deletePregao(int id) async {
    try {
      await _pregaoService.delete(id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pregão excluído com sucesso!'), backgroundColor: Colors.green),
      );
      _refreshList();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao excluir pregão: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pregões'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder(
        future: _pregoesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erro ao carregar pregões: ${snapshot.error}'));
          } else if (!snapshot.hasData || (snapshot.data as List).isEmpty) {
            return const Center(child: Text('Nenhum pregão encontrado.'));
          }
          final pregoes = snapshot.data!;
          return RefreshIndicator(
            onRefresh: () async => _refreshList(),
            child: ListView.builder(
              itemCount: pregoes.length,
              itemBuilder: (context, index) {
                final pregao = pregoes[index];
                return ListTile(
                  title: Text(pregao.idPregao.toString()),
                  subtitle: Text(pregao.descricao),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: ()=> _navigateToForm(pregao: pregao),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          _showDeleteConfirmationDialog(pregao);
                        }
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  void _showDeleteConfirmationDialog(Pregao pregao) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmar Exclusão'),
          content: Text('Tem certeza que deseja excluir o pregão "${pregao.descricao}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                _deletePregao(pregao.idPregao!);
                Navigator.of(context).pop();
              },
              child: const Text('Excluir', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}