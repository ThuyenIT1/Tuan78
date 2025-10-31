import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart';

class StorageService {
  static const String _todosKey = 'todos';

  // Save todos to local storage
  Future<bool> saveTodos(List<Todo> todos) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> todosJson =
          todos.map((todo) => json.encode(todo.toJson())).toList();
      return await prefs.setStringList(_todosKey, todosJson);
    } catch (e) {
      print('Error saving todos: $e');
      return false;
    }
  }

  // Load todos from local storage
  Future<List<Todo>> loadTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String>? todosJson = prefs.getStringList(_todosKey);

      if (todosJson == null || todosJson.isEmpty) {
        return [];
      }

      return todosJson
          .map((todoJson) => Todo.fromJson(json.decode(todoJson)))
          .toList();
    } catch (e) {
      print('Error loading todos: $e');
      return [];
    }
  }

  // Clear all todos
  Future<bool> clearTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_todosKey);
    } catch (e) {
      print('Error clearing todos: $e');
      return false;
    }
  }
}
