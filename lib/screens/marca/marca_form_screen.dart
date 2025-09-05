import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../models/marca.dart';
import '../../services/impl/marca_service.dart';

class MarcaFormScreen extends StatefulWidget {
  final Marca? marca;
  const MarcaFormScreen({super.key, this.marca});

  @override
  State<MarcaFormScreen> createState() => _MarcaFormScreenState();
}

class _MarcaFormScreenState extends State<MarcaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idFornecedorController = TextEditingController();
  final _marcaService = MarcaService();
  bool _isLoading = false;

  bool get _isEditing => widget.marca != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _idFornecedorController.text = widget.marca!.idFornecedor.toString();
    }
  }

  Future<void> _saveMarca() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      final marca = Marca(
        idMarca: widget.marca?.idMarca,
        idFornecedor: int.parse(_idFornecedorController.text),
      );
      await _marcaService.save(marca);
      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  void dispose() {
    _idFornecedorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Marca' : 'Nova Marca'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _idFornecedorController,
                decoration: const InputDecoration(
                    labelText: 'ID do Fornecedor',
                    border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) =>
                    (value == null || value.trim().isEmpty)
                        ? 'Insira o ID do fornecedor.'
                        : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _saveMarca,
                icon: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.save),
                label: const Text('Salvar'),
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}