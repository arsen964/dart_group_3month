import 'package:flutter/material.dart';
import 'package:flutter_application_2/add/add_page.dart';
import 'package:flutter_application_2/home/home_state.dart';
import 'package:flutter_application_2/home/home_cubit.dart';
import 'package:flutter_application_2/settings/settings_page.dart';
import 'package:flutter_application_2/todo_details/todo_details_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final tasks = state.tasks;
        final selectedDate = state.selectedDate ?? DateTime.now();
        final selectedTasks = tasks.where((todo) {
          final date = DateTime.tryParse(todo.deadline);

          if (date == null) return false;

          return date.year == selectedDate.year &&
              date.month == selectedDate.month &&
              date.day == selectedDate.day;
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Мои задачи',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            backgroundColor: Theme.of(context).colorScheme.surface,
            foregroundColor: Colors.black,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [
              IconButton(
                icon: Icon(Icons.settings, color: Colors.black54),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SettingsPage()),
                  );
                },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Контейнер прогресса
                GestureDetector(
                  onTap: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                      locale: const Locale('ru', 'RU'),
                    );

                    if (pickedDate != null && context.mounted) {
                      context.read<HomeCubit>().selectDate(pickedDate);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${selectedDate.day}.${selectedDate.month}.${selectedDate.year}',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${selectedTasks.where((todo) => todo.isDone).length}/${selectedTasks.length}',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.blueAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: selectedTasks.isEmpty
                                ? 0
                                : selectedTasks
                                          .where((todo) => todo.isDone)
                                          .length /
                                      selectedTasks.length,
                            minHeight: 10,
                            backgroundColor: Colors.grey.shade200,
                            color: Colors.blueAccent,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Нажмите, чтобы выбрать дату',
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Список задач',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 15),

                Expanded(
                  child: selectedTasks.isEmpty
                      ? Center(
                          child: Text(
                            'На ${selectedDate.day}.${selectedDate.month} нет задач',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: selectedTasks.length,
                          itemBuilder: (context, index) {
                            final todo = selectedTasks[index];
                            final originalIndex = tasks.indexOf(todo);
                            final deadline = DateTime.parse(todo.deadline);

                            return InkWell(
                              borderRadius: BorderRadius.circular(15),
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TodoDetailsPage(todo: todo),
                                  ),
                                );
                                context.read<HomeCubit>().refreshTodos();
                              },
                              child: Card(
                                elevation: 0,
                                color: Theme.of(context).colorScheme.surface,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  side: BorderSide(color: Colors.grey.shade200),
                                ),
                                margin: const EdgeInsets.only(bottom: 12),
                                child: CheckboxListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 5,
                                  ),
                                  value: todo.isDone,
                                  title: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          todo.title,
                                          style: TextStyle(
                                            fontSize: 15,
                                            decoration: todo.isDone
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            color: todo.isDone
                                                ? Colors.grey
                                                : Theme.of(context)
                                                      .colorScheme
                                                      .onSurface,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.edit_outlined),
                                        onPressed: () async {
                                          await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  TodoDetailsPage(todo: todo),
                                            ),
                                          );

                                          context
                                              .read<HomeCubit>()
                                              .refreshTodos();
                                        },
                                      ),
                                    ],
                                  ),
                                  subtitle: Text(
                                    '${deadline.day}.${deadline.month}.${deadline.year}',
                                  ),
                                  activeColor: Colors.blueAccent,
                                  onChanged: (value) {
                                    context.read<HomeCubit>().toggleTask(
                                      originalIndex,
                                      value ?? false,
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddPage(title: 'Новая задача'),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
