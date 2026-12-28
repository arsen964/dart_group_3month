import 'package:flutter_application_2/database/todo.dart';
import 'package:hive/hive.dart';

class AppDatabase {
  final Box box = Hive.box('todoBox');

  List<Todo> _todoList = [];

  AppDatabase() {
    loadTodos();
  }

  void _saveTodos() {
    final data = _todoList.map((todo) {
      return {
        "id": todo.id,
        "title": todo.title,
        "isDone": todo.isDone,
        "deadline": todo.deadline,
        "createdAt": todo.createdAt,
      };
    }).toList();

    box.put('todos', data);
  }

  void loadTodos() {
    final data = box.get('todos', defaultValue: []);

    _todoList = List<Map>.from(data).map((e) {
      return Todo(
        id: e['id'],
        title: e['title'],
        isDone: e['isDone'],
        deadline: e['deadline'],
        createdAt: e['createdAt'],
      );
    }).toList();
  }

  void addTodo(Todo todo) {
    _todoList.insert(0, todo);
    _saveTodos();
  }

  List<Todo> getTodoList() {
    return _todoList;
  }

  void updateTodo(Todo todo) {
    final index = _todoList.indexWhere((item) => item.id == todo.id);

    if (index != -1) {
      _todoList[index] = todo;
      _saveTodos();
    }
  }

  void deleteTodo(int id) {
    _todoList.removeWhere((todo) => todo.id == id);
    _saveTodos();
  }
}
