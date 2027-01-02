class CalculatorState {
  final double result;
  final String operation;
  final String errorMessage;

  CalculatorState({
    this.result = 0,
    this.operation = '',
    this.errorMessage = '',
  });

  CalculatorState copyWith({
    double? result,
    String? operation,
    String? errorMessage,
  }) {
    return CalculatorState(
      result: result ?? this.result,
      operation: operation ?? this.operation,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
