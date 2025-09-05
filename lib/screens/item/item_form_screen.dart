import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/impl/item_service.dart';
import 'package:flutter_application_1/models/item.dart';

class ItemFormScreen extends StatefulWidget{
  final Item? item;
  const ItemFormScreen({super.key, this.item});

  @override
  State<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends State<ItemFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idPregaoController = TextEditingController();
  final _idProdutoController = TextEditingController();
  final _itemService = ItemService();
  bool _isLoading = false;

  bool get _isEditing => widget.item != null;
  
  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _idPregaoController.text = widget.item!.idPregao.toString();
      _idProdutoController.text = widget.item!.idProduto.toString();
    }
  }

  @override
  void dispose() {
    _idPregaoController.dispose();
    _idProdutoController.dispose();
    super.dispose();
  }

  Future<void> _saveItem() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final item = Item(
        idItem: widget.item?.idItem,
        idPregao: int.parse(_idPregaoController.text),
        idProduto: int.parse(_idProdutoController.text),
      );

      try {
        await _itemService.save(item);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Item salvo com sucesso!'), backgroundColor: Colors.green),
          );
          Navigator.of(context).pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro ao salvar item: $e'), backgroundColor: Colors.red),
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
        title: Text(_isEditing ? 'Editar Item' : 'Item Form'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _idProdutoController,
                decoration: const InputDecoration(labelText: 'ID do Produto'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira o ID do Produto';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _idPregaoController,
                decoration: const InputDecoration(labelText: 'ID do Pregão'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira o ID do Pregão';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _saveItem,
                child: _isLoading
                    ? const CircularProgressIndicator()
                    : Text(_isEditing ? 'Salvar Alterações' : 'Adicionar Item'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}