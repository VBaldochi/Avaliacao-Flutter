import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../components/editor.dart';
import '../../models/tarefa.dart';

class FormularioTarefa extends StatefulWidget {
  const FormularioTarefa({super.key});

  @override
  State<FormularioTarefa> createState() => _FormularioTarefaState();
}

class _FormularioTarefaState extends State<FormularioTarefa> {
  final TextEditingController _controladorTitulo = TextEditingController();
  final TextEditingController _controladorDescricao = TextEditingController();
  final TextEditingController _controladorData = TextEditingController();

  DateTime _dataVencimento = DateTime.now().add(const Duration(days: 1));
  double _prioridade = 1.0;
  final DateFormat _formatoData = DateFormat('dd/MM/yyyy');

  @override
  void initState() {
    super.initState();
    _controladorData.text = _formatoData.format(_dataVencimento);
  }

  @override
  void dispose() {
    _controladorTitulo.dispose();
    _controladorDescricao.dispose();
    _controladorData.dispose();
    super.dispose();
  }

  void _selecionarData() async {
    final dataSelecionada = await showDatePicker(
      context: context,
      initialDate: _dataVencimento,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      locale: const Locale('pt', 'BR'),
    );

    if (dataSelecionada != null) {
      setState(() {
        _dataVencimento = dataSelecionada;
        _controladorData.text = _formatoData.format(_dataVencimento);
      });
    }
  }

  void _criarTarefa() {
    final titulo = _controladorTitulo.text.trim();
    final descricao = _controladorDescricao.text.trim();

    // Validação mais detalhada
    if (titulo.isEmpty) {
      _mostrarMensagem('O título é obrigatório');
      return;
    }

    if (titulo.length < 3) {
      _mostrarMensagem('O título deve ter pelo menos 3 caracteres');
      return;
    }

    if (descricao.isEmpty) {
      _mostrarMensagem('A descrição é obrigatória');
      return;
    }

    if (descricao.length < 10) {
      _mostrarMensagem('A descrição deve ter pelo menos 10 caracteres');
      return;
    }

    // Validação da data
    if (_dataVencimento
        .isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
      _mostrarMensagem('A data de vencimento não pode ser no passado');
      return;
    }

    final novaTarefa = Tarefa(
      titulo: titulo,
      descricao: descricao,
      dataVencimento: _dataVencimento,
      prioridade: _prioridade,
    );

    // Feedback de sucesso
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            const Text('Tarefa criada com sucesso!'),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 1),
      ),
    );

    Navigator.pop(context, novaTarefa);
  }

  void _mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: Theme.of(context).colorScheme.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Tarefa'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Editor(
              controller: _controladorTitulo,
              rotulo: 'Título',
              dica: 'Digite o título da tarefa',
              icone: Icons.title,
              obrigatorio: true,
            ),
            Editor(
              controller: _controladorDescricao,
              rotulo: 'Descrição',
              dica: 'Descreva a tarefa em detalhes',
              icone: Icons.description,
              maxLinhas: 3,
              obrigatorio: true,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _controladorData,
                readOnly: true,
                onTap: _selecionarData,
                decoration: InputDecoration(
                  labelText: 'Data de Vencimento *',
                  hintText: 'Selecione a data',
                  prefixIcon: const Icon(Icons.calendar_today),
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                  labelStyle: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).colorScheme.primary,
                      width: 2.0,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Prioridade: ${_prioridade.toInt()}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Slider(
                    value: _prioridade,
                    min: 1.0,
                    max: 5.0,
                    divisions: 4,
                    label: _prioridade.toInt().toString(),
                    onChanged: (valor) {
                      setState(() {
                        _prioridade = valor;
                      });
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Baixa',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                      Text(
                        'Alta',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _criarTarefa,
                  icon: const Icon(Icons.save),
                  label: const Text(
                    'Salvar Tarefa',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
