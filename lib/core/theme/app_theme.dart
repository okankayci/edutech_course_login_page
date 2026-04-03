import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Colors.blueAccent;
  static const Color secondary = Colors.blueGrey;

  static const Color darkBg = Colors.black;

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: darkBg,
    );
  }
}
