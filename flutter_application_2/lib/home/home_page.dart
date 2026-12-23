import 'package:flutter/material.dart';
import 'package:flutter_application_2/add/add_page.dart';
import 'package:flutter_application_2/home/settings_cubit.dart';
import 'package:flutter_application_2/home/home_state.dart';
import 'package:flutter_application_2/home/home_cubit.dart';
import 'package:flutter_application_2/home/settings_page.dart';
import 'package:flutter_application_2/task.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatelessWidget {
  final Function(bool) onThemeChanged;
  const MyHomePage({super.key, required this.onThemeChanged});

  // final String title;
  // int counter = 0;
  // List<String> _todoList = ["Прочитать книгу", ""]

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final tasks = state.tasks;
        final today = DateTime.now();
        final todayTasks = tasks.where((task) {
          return task.date.year == today.year &&
              task.date.month == today.month &&
              task.date.day == today.day;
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
                    MaterialPageRoute(
                      builder: (_) => BlocProvider(
                        create: (_) => SettingsCubit(),
                        child: SettingsPage(onThemeChanged: onThemeChanged),
                      ),
                    ),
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
                Container(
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
                          const Text(
                            'Сегодня',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${todayTasks.where((task) => task.isCompleted).length}/${todayTasks.length}',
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
                          value: todayTasks.isEmpty
                              ? 0
                              : todayTasks
                                        .where((task) => task.isCompleted)
                                        .length /
                                    todayTasks.length,
                          minHeight: 10,
                          backgroundColor: Colors.grey.shade200,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Список задач',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 15),

                Expanded(
                  child: todayTasks.isEmpty
                      ? const Center(child: Text('На сегодня нет задач'))
                      : ListView.builder(
                          itemCount: todayTasks.length,
                          itemBuilder: (context, index) {
                            final task = todayTasks[index];
                            return Card(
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
                                value: task.isCompleted,
                                title: Text(
                                  task.title,
                                  style: TextStyle(
                                    fontSize: 15,
                                    decoration: task.isCompleted
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                    color: task.isCompleted
                                        ? Colors.grey
                                        : Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  '${task.date.day}.${task.date.month}.${task.date.year}',
                                ),
                                activeColor: Colors.blueAccent,
                                onChanged: (value) {
                                  context.read<HomeCubit>().toggleTask(
                                    tasks.indexOf(task),
                                    value ?? false,
                                  );
                                },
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
  // @override
  // Widget build(BuildContext context) {
  //   print("Home Page build");
  //   return Scaffold(
  //     appBar: AppBar(
  //       backgroundColor: Theme.of(context).colorScheme.inversePrimary,
  //       title: Text(widget.title),
  //     ),
  //     body: Center(
  //       child: Column(mainAxisAlignment: .center,
  //       children: [
  //         Expanded(child: ListView.builder(
  //           itemCount: _todoList.length,
  //           itemBuilder: (context, index) {
  //             final item = _todoList[index];
  //             return ListTile(
  //               title: Text('$item'),
  //             );

  //           }
  //           )

  //         ],
  //       ),
  //     ),
  //     floatingActionButton: FloatingActionButton(
  //       onPressed: _onPlusTap,
  //       tooltip: 'Increment',
  //       child: const Icon(Icons.add),
  //     ),
  //   );
  // }

  // void _onPlusTap() {
  //   // setState(() {
  //   //   counter++;
  //   // });

  //   context.read<HomeCubit>().intcrementCounter();
  // }

  // void _onChangedColor() {
  //   context.read<HomeCubit>().changeColor();
  // }
}
