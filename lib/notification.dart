import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.currency_exchange),
            title: Text("Currency rate change alert"),
            subtitle: Text("Get notified when exchange rates fluctuate."),
          ),
          ListTile(
            leading: Icon(Icons.check_circle),
            title: Text("Transaction completed"),
            subtitle: Text("Receive confirmation for successful transactions."),
          ),
          ListTile(
            leading: Icon(Icons.system_update),
            title: Text("System updates"),
            subtitle: Text("Stay informed about app updates and changes."),
          ),
        ],
      ),
    );
  }
}