import 'package:flutter/material.dart';

class AppThemes {
  // 1. Dark Theme (දැනට ඔයා පාවිච්චි කරන ලස්සන Dark Glassmorphic Look එක)
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate 900
    primaryColor: Colors.cyanAccent,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E293B), // Slate 800
      elevation: 0,
    ),
  );

  // 2. Light Theme (අලුතින් එකතු කරන පිරිසිදු සුදු පෙනුම)
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF8FAFC), // Slate 50
    primaryColor: Colors.blue,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 1,
    ),
  );
}

// 🔥 මුළු ඇප් එකේම ThemeMode එක මතක තබා ගන්නා සහ වෙනස් කරන Core Engine එක
class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark; // Default එක Dark විදිහට තියමු

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  // Theme එක මාරු කරන ශ්‍රිතය
  void toggleTheme(bool isOn) {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners(); // මුළු ඇප් එකටම දැනුම් දී වර්ණ මාරු කරයි
  }
}
