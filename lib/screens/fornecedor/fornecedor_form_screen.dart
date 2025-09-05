import 'package:flutter/material.dart';
import '../../models/fornecedor.dart';
import '../../services/impl/fornecedor_service.dart';

class FornecedorFormScreen extends StatefulWidget {
  final Fornecedor? fornecedor;

  const FornecedorFormScreen({super.key, this.fornecedor});

  @override
  State<FornecedorFormScreen> createState() => _FornecedorFormScreenState();
}

class _FornecedorFormScreenState extends State<FornecedorFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cnpjController = TextEditingController();
  final _nomeSocialController = TextEditingController();
  final _fornecedorService = FornecedorService();
  bool _isLoading = false;

  bool get _isEditing => widget.fornecedor != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _cnpjController.text = widget.fornecedor!.cnpj;
      _nomeSocialController.text = widget.fornecedor!.nomeSocial;
    }
  }

  @override
  void dispose() {
    _cnpjController.dispose();
    _nomeSocialController.dispose();
    super.dispose();
  }

  Future<void> _saveFornecedor() async {
    // Valida o formulário
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final fornecedor = Fornecedor(
        idFornecedor: widget.fornecedor?.idFornecedor,
        cnpj: _cnpjController.text,
        nomeSocial: _nomeSocialController.text,
      );

      try {
        // Chama o serviço para salvar os dados
        await _fornecedorService.save(fornecedor);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Fornecedor salvo com sucesso!'), backgroundColor: Colors.green),
          );
          Navigator.of(context).pop(); // Volta para a tela anterior
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Ocorreu um erro ao salvar: $e'), backgroundColor: Colors.red),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Fornecedor' : 'Novo Fornecedor'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _cnpjController,
                decoration: const InputDecoration(labelText: 'CNPJ', border: OutlineInputBorder()),
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Por favor, insira o CNPJ.' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nomeSocialController,
                decoration: const InputDecoration(labelText: 'Nome Social', border: OutlineInputBorder()),
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Por favor, insira o Nome Social.' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _saveFornecedor,
                icon: _isLoading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.save),
                label: const Text('Salvar'),
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}