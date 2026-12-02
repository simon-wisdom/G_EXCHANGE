import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  final Function(ThemeMode) onThemeChanged;
  const SettingsScreen({super.key, required this.onThemeChanged});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isDarkMode = false;
  final LocalAuthentication auth = LocalAuthentication();
  bool isBiometricEnabled = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDarkMode = prefs.getBool('isDarkMode') ?? false;
      isBiometricEnabled = prefs.getBool('isBiometricEnabled') ?? false;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDarkMode);
    await prefs.setBool('isBiometricEnabled', isBiometricEnabled);
  }

  Future<void> authenticate() async {
    try {
      final authenticated = await auth.authenticate(
        localizedReason: 'Use fingerprint or Face ID to login',
        options: const AuthenticationOptions(biometricOnly: true),
      );
      if (authenticated) {
        setState(() => isBiometricEnabled = true);
        _saveSettings();
      }
    } catch (e) {
      debugPrint("Auth error: $e");
    }
  }

  void _toggleTheme(bool value) {
    setState(() => isDarkMode = value);
    widget.onThemeChanged(isDarkMode ? ThemeMode.dark : ThemeMode.light);
    _saveSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: isDarkMode,
            onChanged: _toggleTheme,
          ),
          SwitchListTile(
            title: const Text("Enable Biometric Login"),
            value: isBiometricEnabled,
            onChanged: (value) {
              if (value) authenticate();
            },
          ),
        ],
      ),
    );
  }
}
