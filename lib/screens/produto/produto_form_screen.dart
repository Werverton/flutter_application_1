import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/produto.dart';
import '../../services/impl/produto_service.dart';

class ProdutoFormScreen extends StatefulWidget {
  final Produto? produto;

  const ProdutoFormScreen({super.key, this.produto});

  @override
  State<ProdutoFormScreen> createState() => _ProdutoFormScreenState();
}

class _ProdutoFormScreenState extends State<ProdutoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descricaoController = TextEditingController();
  final _idMarcaController = TextEditingController();
  final _produtoService = ProdutoService();
  bool _isLoading = false;

  bool get _isEditing => widget.produto != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _descricaoController.text = widget.produto!.descricao;
      _idMarcaController.text = widget.produto!.idMarca.toString();
    }
  }

  @override
  void dispose() {
    _descricaoController.dispose();
    _idMarcaController.dispose();
    super.dispose();
  }

  Future<void> _saveProduto() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final produto = Produto(
        idProduto: widget.produto?.idProduto,
        descricao: _descricaoController.text,
        idMarca: int.parse(_idMarcaController.text),
      );

      try {
        await _produtoService.save(produto);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Produto salvo com sucesso!'), backgroundColor: Colors.green),
          );
          Navigator.of(context).pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Ocorreu um erro ao salvar: $e'), backgroundColor: Colors.red),
          );
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Produto' : 'Novo Produto'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _descricaoController,
                decoration: const InputDecoration(labelText: 'Descrição', border: OutlineInputBorder()),
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Insira a descrição.' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _idMarcaController,
                decoration: const InputDecoration(labelText: 'ID da Marca', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Insira o ID da marca.' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _saveProduto,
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