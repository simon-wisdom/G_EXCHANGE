import 'package:flutter/material.dart';
import 'profile.dart';
import 'home_screen.dart';
import 'chart.dart';

class MainScreen extends StatefulWidget {
  final String firstName;
  final String surname;
  final String email;
  final String phone;
  final String country;
  final String dob;
  final bool isGuest;
  final void Function(ThemeMode) onThemeChanged;

  const MainScreen({
    super.key,
    required this.firstName,
    required this.surname,
    required this.email,
    required this.phone,
    required this.country,
    required this.dob,
    required this.onThemeChanged,
    this.isGuest = false,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomeScreen(),
      const CurrencyChartScreen(),
      ProfileScreen(
        firstName: widget.firstName,
        surname: widget.surname,
        email: widget.email,
        phone: widget.phone,
        country: widget.country,
        dob: widget.dob,
        isGuest: widget.isGuest,
        onThemeChanged: widget.onThemeChanged,
      ),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Charts"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
