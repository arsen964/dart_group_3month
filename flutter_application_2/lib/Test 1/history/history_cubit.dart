import 'package:flutter_bloc/flutter_bloc.dart';
import '../database/history_database.dart';
import '../database/history_model.dart';
import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final HistoryDatabase database;

  HistoryCubit(this.database) : super(HistoryState());

  void loadHistory() {
    final history = database.getHistory();

    emit(HistoryState(history: history));
  }

  Future<void> addHistory(HistoryModel item) async {
    await database.addHistory(item);

    loadHistory();
  }
}
