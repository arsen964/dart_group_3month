import 'package:flutter_application_2/database/todo.dart';
import 'package:flutter_application_2/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'add_state.dart';

class AddCubit extends Cubit<AddState> {
  AddCubit() : super(AddState(status: .empty, message: ""));

  void addTodo(String text) {
    final todo = Todo(
      id: 1,
      title: text,
      isDone: false,
      deadline: DateTime.now().toString(),
      createdAt: DateTime.now().toString(),
    );

   

    if (text.isEmpty) {
      emit(state.copyWith(status: .empty, message: "Введите название задачи!"));
    } else if (text.length < 3) {
      emit(
        state.copyWith(
          status: .notEnoughSymbols,
          message: "Название слишком короткое!",
        ),
      );
    } else {
      appDatabase.addTodo(todo);
      emit(
        state.copyWith(status: .success, message: "Задача успешно сохранена!"),
      );
    }
  }
}
