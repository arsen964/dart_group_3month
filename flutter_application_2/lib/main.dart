import 'package:flutter/material.dart';
import 'package:flutter_application_2/database/app_database.dart';
import 'package:flutter_application_2/settings/settings_cubit.dart';
import 'package:flutter_application_2/home/home_cubit.dart';
import 'package:flutter_application_2/home/home_page.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';
import 'package:flutter_application_2/onboarding/onboarding_page.dart';

//import 'package:todo_list11flu/home/home_page.dart';
late final AppDatabase appDatabase;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isDarkTheme = prefs.getBool('isDarkTheme') ?? false;
  final isOnboardingViewed = prefs.getBool('isOnboardingViewed') ?? false;

  await Hive.initFlutter();
  await Hive.openBox('todoBox');

  appDatabase = AppDatabase();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SettingsCubit(isDarkTheme)),
        BlocProvider(create: (_) => HomeCubit()),
      ],
      child: MyApp(isOnboardingViewed: isOnboardingViewed),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isOnboardingViewed;

  const MyApp({super.key, required this.isOnboardingViewed});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, bool>(
      builder: (context, isDarkTheme) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',

          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: Colors.white,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blueAccent,
              brightness: Brightness.light,
            ),
          ),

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

          themeMode: isDarkTheme ? ThemeMode.dark : ThemeMode.light,

          home: isOnboardingViewed
              ? const MyHomePage()
              : const OnboardingPage(),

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
}
