import 'package:flutter/material.dart';
import 'package:flutter_application_2/settings/settings_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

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
                title: Text(state ? 'Тёмная тема' : 'Светлая тема'),
                subtitle: Text(
                  state
                      ? 'Использовать тёмное оформление приложения'
                      : 'Использовать светлое оформление приложения',
                ),
                value: state,
                activeColor: Colors.blue,
                onChanged: (value) {
                  context.read<SettingsCubit>().changeTheme(value);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
