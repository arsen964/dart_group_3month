import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/home/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsCubit extends Cubit<bool> {
  SettingsCubit() : super(false);

  void changeTheme() {
    emit(!state);
  }

  // void intcrementCounter() {
  //   emit(state + 1);
  // }
}

// class HomeCubit extends Cubit<HomeState> {
//   HomeCubit() : super(HomeState(counter: 0, color: Colors.blue));
//   List<Color> _colorList = [
//     Colors.blue,
//     Colors.orange,
//     Colors.amber,
//     Colors.black,
//   ];

//   void intcrementCounter() {
//     emit(state.copyWith(counter: state.counter + 1));
//   }

//   void changeColor() {
//     emit(
//       state.copyWith(color: _colorList[Random().nextInt(_colorList.length)]),
//     );
//   }
// }
