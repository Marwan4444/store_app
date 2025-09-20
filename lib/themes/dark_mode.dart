import 'package:flutter/material.dart';
ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColorDark: Colors.grey.shade300,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.grey.shade300,
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor: Colors.black12,
  primaryColor: Colors.grey[400],
  appBarTheme: const AppBarTheme(
  
    backgroundColor: Colors.black45,
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  cardColor: Colors.grey[900],
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white70),
  ),
);