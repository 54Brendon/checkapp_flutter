import 'package:flutter/material.dart';
import 'package:checkapp/models/task.dart';
import 'package:checkapp/helpers/task_helper.dart';

/// Tela de edição e visualização de uma tarefa.
/// 
/// Permite criar, editar, salvar e deletar tarefas individualmente.
class Taskview extends StatefulWidget {
  final Task task;

  /// Recebe a tarefa que será exibida ou editada.
  const Taskview({super.key, required this.task});

  @override
  _TaskviewState createState() => _TaskviewState();
}

class _TaskviewState extends State<Taskview> {
  /// Controladores dos campos de texto.
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  /// Representa a tarefa que está sendo editada no momento.
  late Task _currentTask;

  @override
  void initState() {
    super.initState();
    // Clona a tarefa recebida para evitar modificar o objeto original diretamente.
    _currentTask = Task.fromJson(widget.task.toJson());

    // Preenche os campos com os dados da tarefa.
    _titleController.text = _currentTask.title;
    _descriptionController.text = _currentTask.description;
  }

  @override
  void dispose() {
    // Libera os controladores de memória ao destruir a tela.
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// Salva a tarefa no banco de dados (inserindo ou atualizando).
  Future<void> _saveTask() async {
    _currentTask.title = _titleController.text;
    _currentTask.description = _descriptionController.text;

    if (_currentTask.id == null || _currentTask.id == 0) {
      // Se não tiver ID, é uma nova tarefa → insere no banco.
      await TaskHelper().insertTask(_currentTask);
    } else {
      // Caso contrário, já existe → atualiza no banco.
      await TaskHelper().updateTask(_currentTask);
    }

    // Retorna a tarefa salva para a tela anterior.
    Navigator.of(context).pop(_currentTask);
  }

  /// Deleta a tarefa atual do banco.
  Future<void> _deleteTask() async {
    if (_currentTask.id != null && _currentTask.id != 0) {
      await TaskHelper().deleteTask(_currentTask.id!); // ✅ garante que id não é nulo
    }
    // Retorna `null` para indicar que foi deletada.
    Navigator.of(context).pop(null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes da Tarefa')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        /// Conteúdo principal da tela.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Campo de texto para o título.
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Título',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            /// Campo de texto para a descrição.
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Descrição',
                border: OutlineInputBorder(),
              ),
              maxLines: 4, // Permite várias linhas.
            ),
            const SizedBox(height: 20),

            /// Checkbox para marcar a tarefa como concluída ou não.
            Row(
              children: [
                const Text('Concluída:', style: TextStyle(fontSize: 18)),
                Checkbox(
                  value: _currentTask.isCompleted.value,
                  onChanged: (bool? value) {
                    setState(() {
                      _currentTask.isCompleted.value = value ?? false;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// Botões de ação: salvar, deletar ou sair.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                /// Salva alterações (ou cria nova tarefa).
                ElevatedButton(
                  onPressed: _saveTask,
                  child: const Text('Salvar'),
                ),

                /// Deleta a tarefa atual.
                ElevatedButton(
                  onPressed: _deleteTask,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Deletar'),
                ),

                /// Fecha a tela sem salvar nada.
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Sair'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
