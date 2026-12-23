import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/home/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsCubit extends Cubit<bool> {
  SettingsCubit() : super(false);

  void changeTheme() async {
     final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isDarkTheme', !state);
    emit(!state);
  }

void _loadTheme() async {
  final prefs = await SharedPreferences.getInstance();
  final isDarkTheme = prefs.getBool('isDarkTheme') ?? false;
  emit(isDarkTheme);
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
