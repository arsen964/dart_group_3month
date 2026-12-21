import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_2/task.dart';

import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  void addTask(String title, DateTime date) {
    if (title.trim().isEmpty) {
      emit(
        HomeState(
          tasks: state.tasks,
          message: 'Введите название задачи',
          isError: true,
        ),
      );
      return;
    }

    final updatedTasks = [
      ...state.tasks,
      Task(title: title.trim(), date: date),
    ];

    emit(HomeState(tasks: updatedTasks, message: 'Успешно сохранено'));
  }

  void toggleTask(int index, bool value) {
    final updatedTasks = [...state.tasks];
    updatedTasks[index].isCompleted = value;
    emit(HomeState(tasks: updatedTasks));
  }

  void clearMessage() {
    emit(HomeState(tasks: state.tasks));
  }
}
