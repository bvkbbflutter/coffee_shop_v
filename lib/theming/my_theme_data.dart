import 'package:flutter/material.dart';

class MyThemeData{

  // Theme Data from light mode
  static ThemeData lightMode = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      background: Colors.grey.shade200,
      primary: Colors.grey.shade400,
      secondary: Colors.grey.shade600,
      inversePrimary: Colors.grey.shade800
    )
  );

  // theme data from dark mode
  static ThemeData darkMode = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.dark(
      background: Colors.grey.shade800,
      primary: Colors.grey.shade600,
      secondary: Colors.grey.shade400,
      inversePrimary: Colors.grey.shade200
    )
  );
}