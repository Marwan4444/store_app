 import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  primaryColorDark: Colors.grey[800],
  primaryColorLight: Colors.grey[300],
  brightness: Brightness.light,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.grey,
    brightness: Brightness.light,
    onBackground: const Color.fromARGB(112, 98, 96, 96)
  ),
  scaffoldBackgroundColor: Colors.grey[100],
  primaryColor: Colors.grey[400],
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    elevation: 0,
  ),
  cardColor: Colors.white,
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.black87),
    bodyMedium: TextStyle(color: Colors.black54),
  ),
);