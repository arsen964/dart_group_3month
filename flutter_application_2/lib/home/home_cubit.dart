import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_2/main.dart';
import 'package:flutter_application_2/database/todo.dart';

import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit()
    : super(
        HomeState(
          tasks: appDatabase.getTodoList(),
          selectedDate: DateTime.now(),
        ),
      );

  void addTask(String title, DateTime date) {
    if (title.trim().isEmpty) {
      emit(
        HomeState(
          tasks: state.tasks,
          selectedDate: state.selectedDate,
          message: 'Введите название задачи',
          isError: true,
        ),
      );
      return;
    }

    final newTodo = Todo(
      id: state.tasks.isEmpty
          ? 1
          : state.tasks.map((todo) => todo.id).reduce((a, b) => a > b ? a : b) +
                1,
      title: title.trim(),
      isDone: false,
      deadline: date.toIso8601String(),
      createdAt: DateTime.now().toIso8601String(),
    );

    appDatabase.addTodo(newTodo);

    emit(
      HomeState(
        tasks: appDatabase.getTodoList(),
        selectedDate: state.selectedDate,
        message: 'Успешно сохранено',
      ),
    );
  }

  void selectDate(DateTime date) {
    emit(HomeState(tasks: state.tasks, selectedDate: date));
  }

  void toggleTask(int index, bool value) {
    final todo = state.tasks[index];

    todo.isDone = value;

    appDatabase.updateTodo(todo);

    emit(
      HomeState(
        tasks: appDatabase.getTodoList(),
        selectedDate: state.selectedDate,
      ),
    );
  }

  void clearMessage() {
    emit(HomeState(tasks: state.tasks, selectedDate: state.selectedDate));
  }

  void refreshTodos() {
    emit(
      HomeState(
        tasks: appDatabase.getTodoList(),
        selectedDate: state.selectedDate,
      ),
    );
  }
}
