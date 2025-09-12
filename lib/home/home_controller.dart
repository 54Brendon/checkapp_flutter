// home_controller.dart
import 'package:get/get.dart';
import '../helpers/task_helper.dart';
import '../models/task.dart';

/// Controlador principal da tela inicial.
/// 
/// Responsável por gerenciar o estado das tarefas usando GetX
/// e se comunicar com o [TaskHelper] para acessar o banco de dados.
class HomeController extends GetxController {
  /// Lista observável de tarefas.
  /// Sempre que for modificada, a interface será atualizada automaticamente.
  var tasksList = <Task>[].obs;

  /// Estado de carregamento (true = carregando, false = concluído).
  var isLoading = true.obs;

  /// Instância do helper que faz as operações no Supabase.
  final TaskHelper _helper = TaskHelper();

  /// Método chamado automaticamente ao inicializar o controller.
  /// Aqui já carregamos as tarefas existentes no banco.
  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  /// Carregar todas as tarefas do banco e atualizar a lista observável.
  Future<void> loadTasks() async {
    isLoading.value = true;
    tasksList.value = await _helper.getAllTasks(); // Busca todas as tarefas
    isLoading.value = false;
  }

  /// Adicionar uma nova tarefa ao banco e à lista local.
  Future<Task> addTask(Task task) async {
    await _helper.insertTask(task); // Insere no banco
    tasksList.add(task);            // Atualiza a lista observável
    return task;
  }

  /// Atualizar uma tarefa existente.
  /// 
  /// Se a tarefa tiver um ID válido, atualiza no banco e também na lista local.
  Future<void> updateTask(Task task) async {
    if (task.id != null) {
      await _helper.updateTask(task);
      int index = tasksList.indexWhere((t) => t.id == task.id);
      if (index != -1) tasksList[index] = task; // Substitui na lista
    }
  }

  /// Deletar uma tarefa do banco e da lista local.
  Future<void> deleteTask(Task task) async {
    if (task.id != null) {
      await _helper.deleteTask(task.id!);
      tasksList.remove(task);
    }
  }

  /// Marcar todas as tarefas como concluídas ou pendentes.
  Future<void> toggleAll(bool completed) async {
    for (var task in tasksList) {
      task.isCompleted.value = completed; // Marca como concluída ou não
      await _helper.updateTask(task);     // Atualiza no banco
    }
    tasksList.refresh(); // Notifica a UI para atualizar
  }

  /// Retornar apenas as tarefas concluídas.
  List<Task> getCompletedTasks() =>
      tasksList.where((t) => t.isCompleted.value).toList();

  /// Retornar apenas as tarefas pendentes.
  List<Task> getPendingTasks() =>
      tasksList.where((t) => !t.isCompleted.value).toList();

  /// Pesquisar tarefas pelo título (case-insensitive).
  List<Task> searchTasks(String query) {
    return tasksList
        .where((t) => t.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  /// Deletar todas as tarefas (uma a uma) e limpar a lista.
  Future<void> clearAllTasks() async {
    for (var task in tasksList) {
      if (task.id != null) {
        await _helper.deleteTask(task.id!);
      }
    }
    tasksList.clear();
  }
}
