import 'package:flutter/material.dart';
import 'package:flutter_application_2/add/add_page.dart';
import 'package:flutter_application_2/task.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  //Выделяет память для вашего экрана с состоянием
  @override
  State<MyHomePage> createState() {
    print("Home Page createState");
    return _MyHomePageState();
  }
}

class _MyHomePageState extends State<MyHomePage> {
  List<Task> tasks = [];
  List<Task> get todayTasks {
  final today = DateTime.now();

  return tasks.where((task) {
    return task.date.year == today.year &&
        task.date.month == today.month &&
        task.date.day == today.day;
  }).toList();
}
  
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Мои задачи'),
        backgroundColor: Colors.blueAccent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Сегодня',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${tasks.where((task) => task.isCompleted).length}/${tasks.length}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: tasks.isEmpty
                    ? 0
                    : tasks.where((task) => task.isCompleted).length /
                          tasks.length,
                minHeight: 10,
                backgroundColor: Colors.grey.shade200,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 30),

            const Text('Список задач', style: TextStyle(fontSize: 16)),

            const SizedBox(height: 15),

            Expanded(
              child: tasks.isEmpty
                  ? const Center(child: Text('Пока нет задач'))
                  : ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final task = tasks[index];

                        return Card(
                          elevation: 0,
                          color: Colors.white,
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
                                    : Colors.black87,
                              ),
                            ),
                            subtitle: Text(
                              '${task.date.day}.${task.date.month}.${task.date.year}',
                            ),
                            activeColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            onChanged: (value) {
                              setState(() {
                                task.isCompleted = value!;
                              });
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
        onPressed: _onAddTap,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _onAddTap() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddPage(title: 'Новая задача'),
      ),
    );

    if (result != null) {
      setState(() {
        tasks.add(Task(title: result['title'], date: result['date']));
      });
    }
  }
}
