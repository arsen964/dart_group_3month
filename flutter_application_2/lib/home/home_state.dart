import 'package:flutter/material.dart';

class HomeState {
  final int counter;
  final Color color;

  const HomeState({required this.counter, required this.color});

  HomeState copyWith({int? counter, Color? color}) {
    return HomeState(counter: counter ?? this.counter, color: color ?? this.color);
  }
}