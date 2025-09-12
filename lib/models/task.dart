import 'package:get/get.dart';

class Task {
  int? id;
  String title;
  String description;
  var isCompleted = false.obs; // agora é RxBool

  Task({
    this.id,
    required this.title,
    required this.description,
    bool isCompleted = false,
  }) {
    this.isCompleted.value = isCompleted;
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as int?,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isCompleted: json['is_completed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'is_completed': isCompleted.value,
    };
  }
}
