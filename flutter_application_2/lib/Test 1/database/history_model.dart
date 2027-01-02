class HistoryModel {
  final double firstNumber;
  final double secondNumber;
  final String operation;
  final double result;

  HistoryModel({
    required this.firstNumber,
    required this.secondNumber,
    required this.operation,
    required this.result,
  });

  String get expression {
    return '$firstNumber $operation $secondNumber = $result';
  }

  Map<String, dynamic> toMap() {
    return {
      'firstNumber': firstNumber,
      'secondNumber': secondNumber,
      'operation': operation,
      'result': result,
    };
  }

  factory HistoryModel.fromMap(Map data) {
    return HistoryModel(
      firstNumber: data['firstNumber'],
      secondNumber: data['secondNumber'],
      operation: data['operation'],
      result: data['result'],
    );
  }
}
