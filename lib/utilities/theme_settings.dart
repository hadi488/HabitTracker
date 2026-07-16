import 'package:flutter/material.dart';

class ThemeSettings {
  static const accentColor = Color(0xffbfa47d);
  static const darkBg = Color(0xff1d1a16);
  static const lightBg = Colors.white;
  static const surface = Color(0xff23201b);
  static ThemeData lightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightBg,
      primaryColor: accentColor,
      colorScheme: ColorScheme.light(
        primary: accentColor,
        surface: Colors.black12,
        onPrimaryContainer: Colors.black12,
        secondary: Color(0xff8f734c),
        onSurface: Colors.black87,
        onPrimary: Colors.white,
      ),
      textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.black45)),
      iconTheme: IconThemeData(color: Colors.black54),
      appBarTheme: AppBarTheme(
        backgroundColor: lightBg,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87),
        titleTextStyle: TextStyle(
          color: Colors.black87,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      primaryColor: accentColor,
      colorScheme: ColorScheme.dark(
        primary: accentColor,
        surface: surface,
        onPrimaryContainer: darkBg,
        secondary: accentColor,
        onSurface: Colors.white60,
        onPrimary: Colors.black,
      ),
      textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white70)),
      iconTheme: IconThemeData(color: Colors.white70),
      appBarTheme: AppBarTheme(
        backgroundColor: darkBg,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white70),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
