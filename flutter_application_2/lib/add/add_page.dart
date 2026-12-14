import 'dart:async';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/material.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key, required this.title});

  final String title;

  @override
  State<AddPage> createState() {
   
    return _AddPageState();
  }
}

class _AddPageState extends State<AddPage> {
  TextEditingController _textEditingController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  late Timer timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(Duration(seconds: 1), (_) {
      final date = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Новая задача"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            TextField(
              controller: _textEditingController,
              decoration: InputDecoration(
                labelText: "Введите название задачи",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            ListTile(
              leading: Icon(Icons.calendar_month),
              title: Text(
                '${selectedDate.day}.${selectedDate.month}.${selectedDate.year}',
              ),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2035),
                );

                if (date != null) {
                  setState(() {
                    selectedDate = date;
                  });
                }
              },
            ),
            SizedBox(height: 30),
            TextButton(onPressed: _onSaveTap, child: Text("Сохранить")),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    
    super.dispose();
    timer.cancel();
    _textEditingController.dispose();
    
  }

  void _onSaveTap() {
    if (_textEditingController.text.trim().isEmpty) {
      return;
    }

    Navigator.of(
      context,
    ).pop({'title': _textEditingController.text.trim(), 'date': selectedDate});
  }
}
