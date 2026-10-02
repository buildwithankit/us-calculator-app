import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/calculator_screen.dart';
import 'theme/app_theme.dart';

class UsCalculatorApp extends StatelessWidget {
  final SharedPreferences prefs;

  const UsCalculatorApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Us Calculator',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(prefs: prefs),
    );
  }
}
