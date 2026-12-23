class CalculatorState {
  final double result;
  final String operation;
  final String errorMessage;

  CalculatorState({
    this.result = 0,
    this.operation = '',
    this.errorMessage = '',
  });
}