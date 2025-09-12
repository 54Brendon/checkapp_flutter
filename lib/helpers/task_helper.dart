import 'package:supabase_flutter/supabase_flutter.dart'; 
import '../models/task.dart';

/// Classe auxiliar responsável por lidar com as operações de CRUD (Create, Read, Update, Delete)
/// na tabela `tasks` do banco de dados Supabase.
class TaskHelper {
  /// Instância do cliente Supabase já inicializada na aplicação
  final client = Supabase.instance.client;

  /// Carregar todas as tarefas do banco de dados.
  /// 
  /// Retorna uma lista de objetos [Task].
  Future<List<Task>> getAllTasks() async {
    try {
      // Busca todas as tarefas da tabela 'tasks', ordenadas pelo campo 'id'
      final data = await client
          .from('tasks')
          .select()
          .order('id', ascending: true) as List<dynamic>;

      // Converte cada registro retornado em um objeto Task
      return data.map((e) => Task.fromJson(e)).toList();
    } catch (e) {
      // Caso ocorra algum erro, imprime no console e retorna uma lista vazia
      print('Erro ao buscar tarefas: $e');
      return [];
    }
  }

  /// Inserir uma nova tarefa no banco de dados.
  /// 
  /// Retorna a [Task] inserida com o `id` gerado pelo banco,
  /// ou `null` caso ocorra algum erro.
  Future<Task?> insertTask(Task task) async {
    try {
      // Insere uma nova linha na tabela 'tasks' com os campos fornecidos
      final data = await client
          .from('tasks')
          .insert({
            'title': task.title,
            'description': task.description,
            'is_completed': task.isCompleted,
          })
          .select() as List<dynamic>; // Retorna os dados inseridos

      // Caso a inserção tenha sucesso, atualiza o objeto local com o id gerado
      if (data.isNotEmpty) {
        task.id = data[0]['id']; // O ID é atribuído pelo banco
        return task;
      }
    } catch (e) {
      print('Erro ao inserir tarefa: $e');
    }
    return null;
  }

  /// Atualizar os dados de uma tarefa existente no banco de dados.
  /// 
  /// Recebe um objeto [Task] já existente com ID.
  Future<void> updateTask(Task task) async {
    try {
      // Atualiza a linha da tabela correspondente ao ID da tarefa
      await client
          .from('tasks')
          .update({
            'title': task.title,
            'description': task.description,
            'is_completed': task.isCompleted,
          })
          .eq('id', task.id!); // Condição de filtro pelo id
    } catch (e) {
      print('Erro ao atualizar tarefa: $e');
    }
  }

  /// Deletar uma tarefa específica pelo seu [id].
  Future<void> deleteTask(int id) async {
    try {
      await client.from('tasks').delete().eq('id', id);
    } catch (e) {
      print('Erro ao deletar tarefa: $e');
    }
  }

  /// Deletar todas as tarefas da tabela.
  Future<void> deleteAllTasks() async {
    try {
      await client.from('tasks').delete();
    } catch (e) {
      print('Erro ao deletar todas as tarefas: $e');
    }
  }
}
