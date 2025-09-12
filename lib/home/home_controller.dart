// home_controller.dart
import 'package:get/get.dart';
import '../helpers/task_helper.dart';
import '../models/task.dart';

class HomeController extends GetxController {
  var tasksList = <Task>[].obs;
  var isLoading = true.obs;

  final TaskHelper _helper = TaskHelper();

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  /// Carrega todas as tarefas
  Future<void> loadTasks() async {
    isLoading.value = true;
    tasksList.value = await _helper.getAllTasks(); // agora retorna List<Task>
    isLoading.value = false;
  }

  /// Adiciona uma nova tarefa
  Future<Task> addTask(Task task) async {
    await _helper.insertTask(task);
    tasksList.add(task);
    return task;
  }

  /// Atualiza uma tarefa existente
  Future<void> updateTask(Task task) async {
    if (task.id != null) {
      await _helper.updateTask(task);
      int index = tasksList.indexWhere((t) => t.id == task.id);
      if (index != -1) tasksList[index] = task;
    }
  }

  /// Deleta uma tarefa
  Future<void> deleteTask(Task task) async {
    if (task.id != null) {
      await _helper.deleteTask(task.id!);
      tasksList.remove(task);
    }
  }

    /// Marca todas as tarefas como concluídas ou não concluídas
  Future<void> toggleAll(bool completed) async {
    for (var task in tasksList) {
      task.isCompleted.value = completed; // ✅ corrigido
      await _helper.updateTask(task);
    }
    tasksList.refresh();
  }

  /// Filtra tarefas concluídas
  List<Task> getCompletedTasks() =>
      tasksList.where((t) => t.isCompleted.value).toList(); // ✅ corrigido

  /// Filtra tarefas pendentes
  List<Task> getPendingTasks() =>
      tasksList.where((t) => !t.isCompleted.value).toList(); // ✅ corrigido

  /// Pesquisa tarefas por nome
  List<Task> searchTasks(String query) {
    return tasksList
        .where((t) => t.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  /// Limpa todas as tarefas
  Future<void> clearAllTasks() async {
    for (var task in tasksList) {
      if (task.id != null) {
        await _helper.deleteTask(task.id!);
      }
    }
    tasksList.clear();
  }
}
