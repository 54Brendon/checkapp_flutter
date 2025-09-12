import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task.dart';

class TaskHelper {
  final client = Supabase.instance.client;

  /// Carregar todas as tarefas
  Future<List<Task>> getAllTasks() async {
    try {
      final data = await client
          .from('tasks')
          .select()
          .order('id', ascending: true) as List<dynamic>;

      return data.map((e) => Task.fromJson(e)).toList();
    } catch (e) {
      print('Erro ao buscar tarefas: $e');
      return [];
    }
  }

  /// Inserir nova tarefa
  Future<Task?> insertTask(Task task) async {
    try {
      final data = await client
          .from('tasks')
          .insert({
            'title': task.title,
            'description': task.description,
            'is_completed': task.isCompleted,
          })
          .select() as List<dynamic>;

      if (data.isNotEmpty) {
        task.id = data[0]['id']; // id vem do banco
        return task;
      }
    } catch (e) {
      print('Erro ao inserir tarefa: $e');
    }
    return null;
  }

  /// Atualizar tarefa
  Future<void> updateTask(Task task) async {
    try {
      await client
          .from('tasks')
          .update({
            'title': task.title,
            'description': task.description,
            'is_completed': task.isCompleted,
          })
          .eq('id', task.id!);
    } catch (e) {
      print('Erro ao atualizar tarefa: $e');
    }
  }

  /// Deletar tarefa
  Future<void> deleteTask(int id) async {
    try {
      await client.from('tasks').delete().eq('id', id);
    } catch (e) {
      print('Erro ao deletar tarefa: $e');
    }
  }

  /// Deletar todas as tarefas
  Future<void> deleteAllTasks() async {
    try {
      await client.from('tasks').delete();
    } catch (e) {
      print('Erro ao deletar todas as tarefas: $e');
    }
  }
}
