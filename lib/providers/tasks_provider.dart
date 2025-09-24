import 'package:flutter/material.dart';
import '../db/tasks_db.dart';
import '../models/task.dart';

class TasksProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  Future<void> loadTasks() async {
    _tasks = await TasksDB.instance.readAll();
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    await TasksDB.instance.create(task);
    await loadTasks();
  }

  Future<void> updateTask(Task task) async {
    await TasksDB.instance.update(task);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await TasksDB.instance.delete(id);
    await loadTasks();
  }
}
