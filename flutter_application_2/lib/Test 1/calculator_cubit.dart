import 'package:flutter_bloc/flutter_bloc.dart';

import 'calculator_state.dart';

class CalculatorCubit extends Cubit<CalculatorState> {
  CalculatorCubit() : super(CalculatorState());

  void calculate(double first, double second, String operation) {
    if (operation == '÷' && second == 0) {
      emit(CalculatorState(errorMessage: 'На ноль делить нельзя!'));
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

    emit(CalculatorState(result: result, operation: operation));
  }

  void reset() {
    emit(CalculatorState());
  }
}
