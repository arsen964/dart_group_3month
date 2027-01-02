import 'package:hive_flutter/hive_flutter.dart';

import 'history_model.dart';

class HistoryDatabase {
  static const String boxName = 'historyBox';

  // Инициализация Hive
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName);
  }

  // Получение Box
  Box get box => Hive.box(boxName);

  // Сохранение вычисления
  Future<void> addHistory(HistoryModel history) async {
    await box.add(history.toMap());
  }

  // Получение всей истории
  List<HistoryModel> getHistory() {
    return box.values
        .map((item) {
          return HistoryModel.fromMap(Map.from(item));
        })
        .toList()
        .reversed
        .toList();
  }
}
