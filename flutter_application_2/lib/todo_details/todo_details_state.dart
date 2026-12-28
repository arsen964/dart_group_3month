import 'package:flutter_application_2/database/todo.dart';

class TodoDetailsState {
  final Todo todo;
  final String? message;
  final bool isError;

  const TodoDetailsState({
    required this.todo,
    this.message,
    this.isError = false,
  });
}