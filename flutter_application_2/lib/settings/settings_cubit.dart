import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsCubit extends Cubit<bool> {
  SettingsCubit(bool initialTheme) : super(initialTheme);

  Future<void> changeTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isDarkTheme', value);

    emit(value);
  }
}
