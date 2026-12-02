import 'package:flutter/material.dart';
import 'login.dart';
import 'theme.dart';

void main() {
  runApp(const GExchangeApp());
}

class GExchangeApp extends StatefulWidget {
  const GExchangeApp({super.key});

  @override
  State<GExchangeApp> createState() => _GExchangeAppState();
}

class _GExchangeAppState extends State<GExchangeApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _updateTheme(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GExchange',
      theme: lightAppTheme,
      darkTheme: darkAppTheme,
      themeMode: _themeMode,
      home: LoginScreen(onThemeChanged: _updateTheme),
    );
  }
}
