import 'package:flutter_application_2/database/todo.dart';
import 'package:flutter_application_2/main.dart';

abstract class AppRepository {
  void addTodo(Todo todo); 

  List<Todo> getTodoList();
   
  void updateTodo(Todo todo);

  void deleteTodo(); 
}

class AppRepositoryImpl extends AppRepository {
  @override
  void addTodo(Todo todo) {
    appDatabase.addTodo(todo);
   
  }

  @override
  void deleteTodo() {
    
  }

  @override
  List<Todo> getTodoList() {
    return appDatabase.getTodoList();
  }

  @override
  void updateTodo(Todo todo) {
   
  }

}