import 'package:flutter/material.dart';

abstract class ThemePerson {
  static final ThemeData modeClaire = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent,
    brightness: Brightness.light,
    ),
    useMaterial3: true,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.pink,
      foregroundColor: Colors.white,
    )
    
  );
  static final ThemeData modeSombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple,
    brightness: Brightness.dark,
    ),
    useMaterial3: true,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.purple,
      foregroundColor: Colors.white,
      centerTitle: true,
    )
  );
}