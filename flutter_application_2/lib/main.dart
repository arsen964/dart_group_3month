import 'package:flutter/material.dart';
import 'package:flutter_application_2/home/settings_cubit.dart';
import 'package:flutter_application_2/home/home_cubit.dart';
import 'package:flutter_application_2/home/home_page.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

//import 'package:todo_list11flu/home/home_page.dart';

void main() async {
  final prefs = await SharedPreferences.getInstance();
  final isDarkTheme = prefs.getBool('isDarkTheme') ?? false;
  print("isDarkTheme : $isDarkTheme");

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SettingsCubit()),
        BlocProvider(create: (_) => HomeCubit()),
      ],
      child: MyApp(isDarkTheme: isDarkTheme),
    ),
  );
}

class MyApp extends StatefulWidget {
  bool isDarkTheme;
 MyApp({super.key, required this.isDarkTheme});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, bool>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',

          // Светлая тема
          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: Colors.white,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blueAccent,
              brightness: Brightness.light,
            ),
          ),

          // Тёмная тема
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF211D2B),

            colorScheme: const ColorScheme.dark(
              primary: Color(0xFFD6C4F5),
              secondary: Color(0xFFB99AE8),
              surface: Color(0xFF30283D),
              onSurface: Colors.white,
              onPrimary: Color(0xFF211D2B),
              onSecondary: Color(0xFF211D2B),
              outline: Color(0xFF493765),
            ),

            cardTheme: const CardThemeData(
              color: Color(0xFF30283D),
              elevation: 0,
            ),

            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF211D2B),
              foregroundColor: Colors.white,
              elevation: 0,
            ),

            textTheme: const TextTheme(
              bodyLarge: TextStyle(color: Colors.white),
              bodyMedium: TextStyle(color: Colors.white),
              titleLarge: TextStyle(color: Colors.white),
            ),
          ),
          // Переключение темы
          themeMode: widget.isDarkTheme ? ThemeMode.dark : ThemeMode.light,

          home: MyHomePage(onThemeChanged: onThemeChanged),

          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('ru', 'RU')],
          locale: const Locale('ru', 'RU'),
        );


      },
    );
  }

  void onThemeChanged(bool isDarkTheme) {
    setState(() {
      widget.isDarkTheme = isDarkTheme;
    });
  }
}
