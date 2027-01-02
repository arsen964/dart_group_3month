import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  // Сохраняем первое число
  Future<void> saveFirstNumber(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('firstNumber', value);
  }

  // Сохраняем второе число
  Future<void> saveSecondNumber(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('secondNumber', value);
  }

  // Сохраняем операцию
  Future<void> saveOperation(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('operation', value);
  }

  // Сохраняем результат
  Future<void> saveResult(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('result', value);
  }

  // Получаем первое число
  Future<String> getFirstNumber() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('firstNumber') ?? '';
  }

  // Получаем второе число
  Future<String> getSecondNumber() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('secondNumber') ?? '';
  }

  // Получаем операцию
  Future<String> getOperation() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('operation') ?? '';
  }

  // Получаем результат
  Future<double> getResult() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble('result') ?? 0;
  }
}
