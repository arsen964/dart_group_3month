import 'package:flutter_bloc/flutter_bloc.dart';

import 'calculator_state.dart';
import '../database/preferences_service.dart';
import '../database/history_model.dart';
import '../history/history_cubit.dart';

class CalculatorCubit extends Cubit<CalculatorState> {
  CalculatorCubit() : super(CalculatorState());

  final PreferencesService preferencesService = PreferencesService();

  Future<void> loadSavedData() async {
    final operation = await preferencesService.getOperation();
    final result = await preferencesService.getResult();

    emit(
      state.copyWith(result: result, operation: operation, errorMessage: ''),
    );
  }

  Future<void> saveFirstNumber(String value) async {
    await preferencesService.saveFirstNumber(value);
  }

  Future<void> saveSecondNumber(String value) async {
    await preferencesService.saveSecondNumber(value);
  }

  void calculate(
    double first,
    double second,
    String operation,
    HistoryCubit historyCubit,
  ) {
    if (operation == '÷' && second == 0) {
      emit(state.copyWith(errorMessage: 'На ноль делить нельзя!'));
      return;
    }

    double result = 0;

    switch (operation) {
      case '+':
        result = first + second;
        break;
      case '-':
        result = first - second;
        break;
      case '×':
        result = first * second;
        break;
      case '÷':
        result = first / second;
        break;
    }

    emit(
      state.copyWith(result: result, operation: operation, errorMessage: ''),
    );

    preferencesService.saveOperation(operation);
    preferencesService.saveResult(result);

    historyCubit.addHistory(
      HistoryModel(
        firstNumber: first,
        secondNumber: second,
        operation: operation,
        result: result,
      ),
    );
  }

  void reset() {
    emit(CalculatorState());
  }
}
