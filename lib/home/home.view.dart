import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import '../models/task.dart';
import 'home_controller.dart';
import '../home/task_view.dart';

/// Tela principal que exibe e gerencia a lista de tarefas.
/// 
/// Usa o [HomeController] para interagir com o banco e manter o estado.
class Homeview extends StatelessWidget {
  Homeview({super.key});

  /// Controller responsável pelas regras de negócio e estado.
  final HomeController controller = Get.put(HomeController());

  /// Controller para o campo de pesquisa.
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// AppBar com título, botões de ações e campo de pesquisa.
      appBar: AppBar(
        title: const Text('Minhas Tarefas'),
        actions: [
          /// Botão para marcar/desmarcar todas as tarefas.
          IconButton(
            icon: const Icon(Icons.select_all),
            onPressed: () => _toggleAllDialog(context),
            tooltip: 'Marcar/Desmarcar todas',
          ),
          /// Botão para excluir todas as tarefas.
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () => _clearAllDialog(context),
            tooltip: 'Limpar todas',
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            /// Campo de pesquisa
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Pesquisar tarefas...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => controller.loadTasks(), // Recarrega todas
                ),
              ),
              /// Filtra em tempo real conforme o usuário digita
              onChanged: (value) {
                controller.tasksList.value = controller.searchTasks(value);
              },
            ),
          ),
        ),
      ),

      /// Botão flutuante para adicionar uma nova tarefa.
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _addNewTask(context),
      ),

      /// Corpo da tela: lista de tarefas ou mensagens de status.
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else if (controller.tasksList.isEmpty) {
          return const Center(child: Text("Sem tarefas cadastradas"));
        } else {
          return ListView.builder(
            itemCount: controller.tasksList.length,
            itemBuilder: (context, index) =>
                _buildTaskItem(context, controller.tasksList[index]),
          );
        }
      }),
    );
  }

  /// Cria o widget visual para cada tarefa.
  Widget _buildTaskItem(BuildContext context, Task task) {
    return Slidable(
      key: ValueKey(task.id),

      /// Ação de "deslizar para excluir".
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (context) => _deleteTask(context, task),
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Deletar',
          ),
        ],
      ),

      /// Conteúdo principal da tarefa.
      child: ListTile(
        title: Text(task.title),
        subtitle: Text(task.description),

        /// Checkbox reativo (usando RxBool do GetX).
        trailing: Obx(() => Checkbox(
              value: task.isCompleted.value,
              onChanged: (bool? value) {
                task.isCompleted.value = value ?? false;
                controller.updateTask(task); // Atualiza no banco
              },
            )),

        /// Ao clicar na tarefa, abre a tela de edição.
        onTap: () => _editTask(context, task),
      ),
    );
  }

  /// Adiciona uma nova tarefa.
  void _addNewTask(BuildContext context) async {
    Task newTask = Task(id: 0, title: '', description: '');
    final result = await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => Taskview(task: newTask)),
    );

    if (result != null && result is Task) {
      await controller.addTask(result);
      Flushbar(
        message: "Tarefa adicionada com sucesso!",
        duration: const Duration(seconds: 3),
      ).show(context);
    }
  }

  /// Edita uma tarefa existente.
  void _editTask(BuildContext context, Task task) async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => Taskview(task: task)),
    );

    if (result != null && result is Task) {
      await controller.updateTask(result);
      Flushbar(
        message: "Tarefa atualizada com sucesso!",
        duration: const Duration(seconds: 3),
      ).show(context);
    }
  }

  /// Exclui uma tarefa.
  void _deleteTask(BuildContext context, Task task) async {
    await controller.deleteTask(task);
    Flushbar(
      message: "Tarefa deletada com sucesso!",
      duration: const Duration(seconds: 3),
    ).show(context);
  }

  /// Exibe diálogo de confirmação para marcar/desmarcar todas as tarefas.
  void _toggleAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Marcar/Desmarcar todas'),
        content: const Text('Deseja marcar todas como concluídas?'),
        actions: [
          TextButton(
            onPressed: () {
              controller.toggleAll(true);
              Navigator.of(context).pop();
            },
            child: const Text('Sim'),
          ),
          TextButton(
            onPressed: () {
              controller.toggleAll(false);
              Navigator.of(context).pop();
            },
            child: const Text('Não'),
          ),
        ],
      ),
    );
  }

  /// Exibe diálogo de confirmação para excluir todas as tarefas.
  void _clearAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Limpar todas'),
        content: const Text('Deseja realmente apagar todas as tarefas?'),
        actions: [
          TextButton(
            onPressed: () {
              controller.clearAllTasks();
              Navigator.of(context).pop();
            },
            child: const Text('Sim'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Não'),
          ),
        ],
      ),
    );
  }
}
