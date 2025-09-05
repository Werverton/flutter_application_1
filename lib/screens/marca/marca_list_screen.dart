import 'package:flutter/material.dart';
import '../../../models/marca.dart';
import '../../services/impl/marca_service.dart';
import 'marca_form_screen.dart';

class MarcaListScreen extends StatefulWidget {
  const MarcaListScreen({super.key});

  @override
  State<MarcaListScreen> createState() => _MarcaListScreenState();
}

class _MarcaListScreenState extends State<MarcaListScreen> {
  late Future<List<Marca>> _marcasFuture;
  final _marcaService = MarcaService();

  @override
  void initState() {
    super.initState();
    _refreshList();
  }

  void _refreshList() {
    setState(() {
      _marcasFuture = _marcaService.getAll();
    });
  }

  void _deleteMarca(int id) async {
    await _marcaService.delete(id);
    _refreshList();
  }

  void _navigateToForm({Marca? marca}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MarcaFormScreen(marca: marca)),
    );
    _refreshList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marcas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder<List<Marca>>(
        future: _marcasFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Nenhuma marca encontrada.'));
          }
          final marcas = snapshot.data!;
          return ListView.builder(
            itemCount: marcas.length,
            itemBuilder: (context, index) {
              final marca = marcas[index];
              return ListTile(
                title: Text('Marca ID: ${marca.idMarca}'),
                subtitle: Text('Fornecedor ID: ${marca.idFornecedor}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () => _navigateToForm(marca: marca),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteMarca(marca.idMarca!),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}