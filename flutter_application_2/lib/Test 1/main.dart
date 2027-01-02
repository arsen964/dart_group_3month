import 'package:flutter/material.dart';
import 'package:flutter_application_2/Test%201/calculator/calculator_page.dart';
import 'package:flutter_application_2/Test%201/database/history_database.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HistoryDatabase.init();

  runApp(CalculatorPage());
}
