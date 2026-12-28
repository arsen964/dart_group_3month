import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_2/database/todo.dart';
import 'package:flutter_application_2/todo_details/todo_details_cubit.dart';
import 'package:flutter_application_2/todo_details/todo_details_state.dart';

class TodoDetailsPage extends StatelessWidget {
  final Todo todo;

  const TodoDetailsPage({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TodoDetailsCubit(todo),
      child: const TodoDetailsView(),
    );
  }
}

class TodoDetailsView extends StatefulWidget {
  const TodoDetailsView({super.key});

  @override
  State<TodoDetailsView> createState() => _TodoDetailsViewState();
}

class _TodoDetailsViewState extends State<TodoDetailsView> {
  late TextEditingController controller;
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();

    final todo = context.read<TodoDetailsCubit>().state.todo;

    controller = TextEditingController(text: todo.title);
    selectedDate = DateTime.parse(todo.deadline);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TodoDetailsCubit, TodoDetailsState>(
      listener: (context, state) {
        if (state.message != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message!)));

          if (!state.isError) {
            Navigator.pop(context);
          }

          context.read<TodoDetailsCubit>().clearMessage();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Редактировать задачу',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              tooltip: 'Удалить задачу',
              onPressed: () {
                context.read<TodoDetailsCubit>().deleteTodo();
                Navigator.pop(context);
              },
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  labelText: 'Название задачи',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              InkWell(
                onTap: _selectDate,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_month),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Дата: ${selectedDate.day}.${selectedDate.month}.${selectedDate.year}',
                        ),
                      ),
                      const Icon(Icons.edit_calendar),
                    ],
                  ),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  context.read<TodoDetailsCubit>().updateTodo(
                    controller.text,
                    selectedDate,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Сохранить изменения'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
