import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';

void main() async {
  // Ensure bindings are initialized before accessing SharedPreferences
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize local storage
  final prefs = await SharedPreferences.getInstance();
  
  runApp(UsCalculatorApp(prefs: prefs));
}
