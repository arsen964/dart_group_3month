import 'package:flutter_application_2/task.dart';

class HomeState {
  final List<Task> tasks;
  final String? message;
  final bool isError;

  const HomeState({this.tasks = const [], this.message, this.isError = false});
}
