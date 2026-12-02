import 'package:flutter/material.dart';

final ThemeData lightAppTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Color(0xFFFFC107), // Gold
  scaffoldBackgroundColor: Colors.white,
  fontFamily: 'Trebuchet',
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.black),
    titleTextStyle: TextStyle(
      color: Colors.black,
      fontSize: 20,
      fontWeight: FontWeight.bold,
      fontFamily: 'EuclidCircularB',
    ),
  ),
  colorScheme: ColorScheme.light(
    primary: Color(0xFFFFC107), // Gold
    secondary: Color(0xFF4CAF50), // Green
    surface: Colors.white,
    background: Colors.white,
    onPrimary: Colors.black,
    onSecondary: Colors.black,
    onSurface: Colors.black,
    onBackground: Colors.black,
    error: Colors.red,
    onError: Colors.white,
  ),
  textTheme: const TextTheme(
    headlineLarge: TextStyle(fontFamily: 'EuclidCircularB', fontSize: 32, fontWeight: FontWeight.bold),
    headlineMedium: TextStyle(fontFamily: 'EuclidCircularB', fontSize: 24, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(fontFamily: 'Trebuchet', fontSize: 18),
    bodyMedium: TextStyle(fontFamily: 'Trebuchet', fontSize: 16),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFFFFC107),
      foregroundColor: Colors.black,
      textStyle: TextStyle(fontWeight: FontWeight.bold),
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  ),
);

final ThemeData darkAppTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Color(0xFFFFC107), // Gold
  scaffoldBackgroundColor: Color(0xFF121212),
  fontFamily: 'Trebuchet',
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFF121212),
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
      fontFamily: 'EuclidCircularB',
    ),
  ),
  colorScheme: ColorScheme.dark(
    primary: Color(0xFFFFC107), // Gold
    secondary: Color(0xFF4CAF50), // Green
    surface: Color(0xFF1E1E1E),
    background: Color(0xFF121212),
    onPrimary: Colors.black,
    onSecondary: Colors.white,
    onSurface: Colors.white,
    onBackground: Colors.white,
    error: Colors.red,
    onError: Colors.white,
  ),
  textTheme: const TextTheme(
    headlineLarge: TextStyle(fontFamily: 'EuclidCircularB', fontSize: 32, fontWeight: FontWeight.bold),
    headlineMedium: TextStyle(fontFamily: 'EuclidCircularB', fontSize: 24, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(fontFamily: 'Trebuchet', fontSize: 18),
    bodyMedium: TextStyle(fontFamily: 'Trebuchet', fontSize: 16),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFFFFC107),
      foregroundColor: Colors.black,
      textStyle: TextStyle(fontWeight: FontWeight.bold),
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  ),
);
