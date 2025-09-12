import 'package:get/get.dart';

/// Modelo que representa uma tarefa no aplicativo.
/// 
/// Usa [RxBool] para que a propriedade `isCompleted` seja reativa,
/// permitindo que a interface seja atualizada automaticamente
/// quando o valor mudar.
class Task {
  int? id; // Identificador único da tarefa (pode ser nulo para novas tarefas)
  String title; // Título da tarefa
  String description; // Descrição detalhada da tarefa
  var isCompleted = false.obs; // ✅ Estado reativo (concluída ou não)

  /// Construtor da classe [Task].
  /// 
  /// - [id] pode ser nulo se a tarefa ainda não foi salva no banco.
  /// - [isCompleted] inicializa o estado da tarefa (padrão: false).
  Task({
    this.id,
    required this.title,
    required this.description,
    bool isCompleted = false,
  }) {
    this.isCompleted.value = isCompleted;
  }

  /// Cria uma instância de [Task] a partir de um JSON (ex: vindo do banco de dados).
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as int?,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isCompleted: json['is_completed'] as bool? ?? false,
    );
  }

  /// Converte a instância de [Task] em um JSON (para salvar no banco de dados).
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'is_completed': isCompleted.value,
    };
  }
}
