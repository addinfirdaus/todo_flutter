import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskController extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  TaskController() {
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('tasks');
    if (data != null) {
      List decoded = jsonDecode(data);
      _tasks.clear();
      _tasks.addAll(decoded.map((e) => Task.fromJson(e)).toList());
      notifyListeners();
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    String encoded = jsonEncode(_tasks.map((e) => e.toJson()).toList());
    await prefs.setString('tasks', encoded);
  }

  void addTask(String title) {
    _tasks.add(Task(title: title));
    _saveTasks();
    notifyListeners();
  }

  void toggleTask(int index) {
    _tasks[index].isDone = !_tasks[index].isDone;
    _saveTasks();
    notifyListeners();
  }
}
