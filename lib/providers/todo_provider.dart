import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TodoProvider with ChangeNotifier {
  List<Task> _tasks = [];
  bool _isDarkMode = false;
  final SharedPreferences _prefs;

  List<Task> get tasks => _tasks;
  bool get isDarkMode => _isDarkMode;

  double get completionPercentage {
    if (_tasks.isEmpty) return 0.0;
    int completedCount = _tasks.where((task) => task.isCompleted).length;
    return completedCount / _tasks.length;
  }

  TodoProvider(this._prefs) {
    _loadFromPrefs();
  }

  void _loadFromPrefs() {
    _isDarkMode = _prefs.getBool('isDarkMode') ?? false;
    
    final tasksString = _prefs.getString('tasks');
    if (tasksString != null) {
      final List<dynamic> decodedList = jsonDecode(tasksString);
      _tasks = decodedList.map((item) => Task.fromJson(item)).toList();
    }
  }

  Future<void> _saveToPrefs() async {
    final encodedList = jsonEncode(_tasks.map((task) => task.toJson()).toList());
    await _prefs.setString('tasks', encodedList);
  }

  void addTask(Task task) {
    _tasks.add(task);
    _saveToPrefs();
    notifyListeners();
  }

  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      _saveToPrefs();
      notifyListeners();
    }
  }

  void toggleTaskStatus(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
      _saveToPrefs();
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _saveToPrefs();
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _prefs.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }
}
