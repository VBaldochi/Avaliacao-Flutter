import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/tarefa.dart';
import '../../components/widgets_customizados.dart';
import 'formulario.dart';

class ListaTarefas extends StatefulWidget {
  const ListaTarefas({super.key});

  @override
  State<ListaTarefas> createState() => _ListaTarefasState();
}

class _ListaTarefasState extends State<ListaTarefas> {
  final List<Tarefa> _tarefas = [];

  @override
  void initState() {
    super.initState();
    // Adicionando algumas tarefas de exemplo
    _tarefas.addAll([
      Tarefa(
        titulo: 'Estudar Flutter',
        descricao: 'Revisar conceitos de StatefulWidget e navegação',
        dataVencimento: DateTime.now().add(const Duration(days: 1)),
        prioridade: 3.0,
      ),
      Tarefa(
        titulo: 'Finalizar projeto',
        descricao: 'Implementar todas as funcionalidades obrigatórias',
        dataVencimento: DateTime.now().add(const Duration(days: 7)),
        prioridade: 5.0,
      ),
    ]);
  }

  void _adicionarTarefa() async {
    final novaTarefa = await Navigator.push<Tarefa>(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const FormularioTarefa(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );

    if (novaTarefa != null) {
      setState(() {
        _tarefas.add(novaTarefa);
      });

      // Feedback visual ao adicionar tarefa
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Text('Tarefa "${novaTarefa.titulo}" adicionada!'),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _alternarStatusTarefa(int indice) {
    setState(() {
      _tarefas[indice] = _tarefas[indice].copyWith(
        finalizada: !_tarefas[indice].finalizada,
      );
    });
  }

  void _removerTarefa(int indice) async {
    final tarefa = _tarefas[indice];

    // Diálogo de confirmação - demonstra boas práticas de UX
    final confirmacao = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmar exclusão'),
          content:
              Text('Deseja realmente excluir a tarefa "${tarefa.titulo}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (confirmacao == true) {
      setState(() {
        _tarefas.removeAt(indice);
      });

      // Feedback com opção de desfazer
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.delete, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(child: Text('Tarefa "${tarefa.titulo}" removida')),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
          action: SnackBarAction(
            label: 'Desfazer',
            textColor: Colors.white,
            onPressed: () {
              setState(() {
                _tarefas.insert(indice, tarefa);
              });
            },
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gerenciador de Tarefas'),
        centerTitle: true,
        elevation: 0,
      ),
      body: _tarefas.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.task_alt,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Nenhuma tarefa cadastrada',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Toque no botão + para adicionar sua primeira tarefa',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _tarefas.length,
              itemBuilder: (context, indice) {
                final tarefa = _tarefas[indice];
                final formatoData = DateFormat('dd/MM/yyyy');

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 2,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: Checkbox(
                      value: tarefa.finalizada,
                      onChanged: (_) => _alternarStatusTarefa(indice),
                    ),
                    title: Text(
                      tarefa.titulo,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: tarefa.finalizada
                            ? TextDecoration.lineThrough
                            : null,
                        color: tarefa.finalizada ? Colors.grey : null,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          tarefa.descricao,
                          style: TextStyle(
                            color: tarefa.finalizada
                                ? Colors.grey
                                : Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withOpacity(0.7),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: InfoWidget(
                                icone: Icons.calendar_today,
                                texto:
                                    'Vencimento: ${formatoData.format(tarefa.dataVencimento)}',
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child:
                                  PrioridadeChip(prioridade: tarefa.prioridade),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _removerTarefa(indice),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionarTarefa,
        tooltip: 'Adicionar Tarefa',
        child: const Icon(Icons.add),
      ),
    );
  }
}
