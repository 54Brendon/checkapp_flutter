// task_view.dart
import 'package:flutter/material.dart';
import 'package:checkapp/models/task.dart';
import 'package:checkapp/helpers/task_helper.dart';

class Taskview extends StatefulWidget {
  final Task task;

  const Taskview({super.key, required this.task});

  @override
  _TaskviewState createState() => _TaskviewState();
}

class _TaskviewState extends State<Taskview> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  late Task _currentTask;

  @override
  void initState() {
    super.initState();
    _currentTask = Task.fromJson(widget.task.toJson());
    _titleController.text = _currentTask.title;
    _descriptionController.text = _currentTask.description;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveTask() async {
    _currentTask.title = _titleController.text;
    _currentTask.description = _descriptionController.text;

    if (_currentTask.id == null || _currentTask.id == 0) {
      await TaskHelper().insertTask(_currentTask);
    } else {
      await TaskHelper().updateTask(_currentTask);
    }

    Navigator.of(context).pop(_currentTask);
  }

  Future<void> _deleteTask() async {
    if (_currentTask.id != null && _currentTask.id != 0) {
      await TaskHelper().deleteTask(_currentTask.id!); // corrigido com "!"
    }
    Navigator.of(context).pop(null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes da Tarefa')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Título',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Descrição',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 20),
            Row(
  children: [
    const Text('Concluída:', style: TextStyle(fontSize: 18)),
    Checkbox(
      value: _currentTask.isCompleted.value, // ✅ corrigido
      onChanged: (bool? value) {
        setState(() {
          _currentTask.isCompleted.value = value ?? false; // ✅ corrigido
        });
      },
    ),
  ],
),

            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _saveTask,
                  child: const Text('Salvar'),
                ),
                ElevatedButton(
                  onPressed: _deleteTask,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Deletar'),
                ),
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
