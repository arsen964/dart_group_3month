import 'package:flutter/material.dart';
import 'package:flutter_application_2/home/settings_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatefulWidget {
  final Function(bool) onThemeChanged;
  const SettingsPage({super.key, required this.onThemeChanged});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<SettingsCubit, bool>(
          builder: (context, state) {
            return Card(
              elevation: 2,
              child: SwitchListTile(
                title: Text(state ? 'Светлая тема' : 'Тёмная тема'),
                subtitle: Text(
                  state
                      ? 'Использовать светлое оформление приложения'
                      : 'Использовать тёмное оформление приложения',
                ),
                value: state,
                activeColor: Colors.blue,
                onChanged: (value) {
                  print("$value");
                  context.read<SettingsCubit>().changeTheme();
                  widget.onThemeChanged(value);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
