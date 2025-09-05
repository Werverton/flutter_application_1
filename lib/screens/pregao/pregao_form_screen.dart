
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/pregao.dart';

class PregaoFormScreen extends StatefulWidget {
  final Pregao? pregao;
  const PregaoFormScreen({super.key, this.pregao});

  @override
  State<PregaoFormScreen> createState() => _PregaoFormScreenState();
}

class _PregaoFormScreenState extends State<PregaoFormScreen> {

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  final TextEditingController _descricaoController = TextEditingController();
  final TextEditingController _numeroController = TextEditingController();
  final TextEditingController _anoController = TextEditingController();
  final TextEditingController _uorgController = TextEditingController();
  
  bool get _isEditing => widget.pregao != null;

  void initState() {
    super.initState();
    if (_isEditing) {
      _descricaoController.text = widget.pregao!.descricao;
      _numeroController.text = widget.pregao!.numero.toString();
      _anoController.text = widget.pregao!.ano.toString();
      _uorgController.text = widget.pregao!.uorg;
    }
  }

  @override
  void dispose() {
    _descricaoController.dispose();
    _numeroController.dispose();
    _anoController.dispose();
    _uorgController.dispose();
    super.dispose();
  }

  Future<void> _savePregao() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final pregao = Pregao(
        idPregao: widget.pregao?.idPregao,
        descricao: _descricaoController.text,
        numero: int.parse(_numeroController.text),
        ano: int.parse(_anoController.text),
        uorg: _uorgController.text,
      );

      try {
        // await _pregaoService.save(pregao);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Pregão salvo com sucesso!'), backgroundColor: Colors.green),
          );
          Navigator.of(context).pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro ao salvar pregão: $e'), backgroundColor: Colors.red),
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
        title: Text(_isEditing ? 'Editar Pregão' : 'Novo Pregão'),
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
                controller: _numeroController,
                decoration: const InputDecoration(labelText: 'Número', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Insira o número.' : null,
              ),
              TextFormField(
                controller: _anoController,
                decoration: const InputDecoration(labelText: 'Ano', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Insira o ano.' : null,
              ),
              TextFormField(
                controller: _uorgController,
                decoration: const InputDecoration(labelText: 'UORG', border: OutlineInputBorder()),
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Insira a UORG.' : null,
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _savePregao,
                      child: Text(_isEditing ? 'Atualizar' : 'Salvar'),
                    ),
            ]
      ),
        ),
      ),
    );
  }
}