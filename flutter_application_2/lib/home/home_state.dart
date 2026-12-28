import 'package:flutter_application_2/database/todo.dart';

class HomeState {
  final List<Todo> tasks;
  final String? message;
  final bool isError;
  final DateTime? selectedDate;

  const HomeState({
    this.tasks = const [],
    this.message,
    this.isError = false,
    this.selectedDate,
  });
}