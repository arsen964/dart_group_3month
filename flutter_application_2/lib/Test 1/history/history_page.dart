import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'history_cubit.dart';
import 'history_state.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF123C2B),

      appBar: AppBar(
        title: const Text(
          'История вычислений',
          style: TextStyle(
            color: Color(0xFFF5D77A),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1D563D),
        iconTheme: const IconThemeData(color: Color(0xFFF5D77A)),
        centerTitle: true,
      ),

      body: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          if (state.history.isEmpty) {
            return const Center(
              child: Text(
                'История вычислений пуста',
                style: TextStyle(color: Color(0xFFF5D77A), fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: state.history.length,
            itemBuilder: (context, index) {
              final item = state.history[index];

              return Card(
                color: const Color(0xFF1D563D),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  leading: const Icon(
                    Icons.calculate,
                    color: Color(0xFFD5B45B),
                  ),
                  title: Text(
                    item.expression,
                    style: const TextStyle(
                      color: Color(0xFFF5D77A),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
