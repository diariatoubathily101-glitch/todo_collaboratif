import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/task_service.dart';

class TaskViewModel extends ChangeNotifier {
  final TaskService service = TaskService();

  List<Task> tasks = [];

  Future<void> loadTasks() async {
    tasks = await service.getTasks();
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    await service.addTask(task);
    await loadTasks();
  }

  Future<void> updateTask(Task task) async {
    await service.updateTask(task);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await service.deleteTask(id);
    await loadTasks();
  }

  Future<void> toggleTask(Task task) async {
    task.completed = !task.completed;

    await service.updateTask(task);

    await loadTasks();
  }
}