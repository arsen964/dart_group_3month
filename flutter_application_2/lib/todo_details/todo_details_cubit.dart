import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_2/main.dart';
import 'package:flutter_application_2/database/todo.dart';

import 'todo_details_state.dart';

class TodoDetailsCubit extends Cubit<TodoDetailsState> {
  TodoDetailsCubit(Todo todo) : super(TodoDetailsState(todo: todo));

  void updateTodo(String title, DateTime date) {
    if (title.trim().isEmpty) {
      emit(
        TodoDetailsState(
          todo: state.todo,
          message: 'Введите название задачи',
          isError: true,
        ),
      );
      return;
    }

    final updatedTodo = Todo(
      id: state.todo.id,
      title: title.trim(),
      isDone: state.todo.isDone,
      deadline: date.toIso8601String(),
      createdAt: state.todo.createdAt,
    );

    appDatabase.updateTodo(updatedTodo);

    emit(
      TodoDetailsState(todo: updatedTodo, message: 'Задача успешно обновлена'),
    );
  }

  void deleteTodo() {
    appDatabase.deleteTodo(state.todo.id);
  }

  void clearMessage() {
    emit(TodoDetailsState(todo: state.todo));
  }
}
