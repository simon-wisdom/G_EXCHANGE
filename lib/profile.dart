import 'package:flutter/material.dart';
import 'settings.dart';
import 'login.dart';

class ProfileScreen extends StatelessWidget {
  final String firstName;
  final String surname;
  final String email;
  final String phone;
  final String country;
  final String dob;
  final bool isGuest;
  final void Function(ThemeMode) onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.firstName,
    required this.surname,
    required this.email,
    required this.phone,
    required this.country,
    required this.dob,
    required this.isGuest,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (isGuest) {
      return Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => LoginScreen(onThemeChanged: onThemeChanged),
              ),
            );
          },
          child: const Text("Login to access profile"),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.grey[300],
                      child: const Icon(Icons.person, size: 40, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("$firstName $surname", style: Theme.of(context).textTheme.titleLarge),
                          const SizedBox(height: 4),
                          Text(email, style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            infoTile(Icons.phone, "Phone", phone),
            infoTile(Icons.location_on, "Country", country),
            infoTile(Icons.cake, "Date of Birth", dob),
            const Divider(),
            settingTile(context, Icons.settings, "Settings", () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsScreen(onThemeChanged: onThemeChanged),
                ),
              );
            }),
            const Divider(),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginScreen(onThemeChanged: onThemeChanged),
                    ),
                  );
                },
                child: const Text("Logout", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(value),
    );
  }

  Widget settingTile(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(label),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
