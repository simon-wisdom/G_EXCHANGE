import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';  // Import this for jsonDecode/jsonEncode

class BalanceManager {
  static Future<double> getBalance(String currency) async {
    final prefs = await SharedPreferences.getInstance();
    String? balancesJson = prefs.getString('balances');

    if (balancesJson == null) {
      return 0.0; // Default balance if not found
    }

    Map<String, dynamic> decoded = jsonDecode(balancesJson);
    return (decoded[currency] ?? 0.0).toDouble();
  }

  static Future<void> updateBalance(String currency, double amount) async {
    final prefs = await SharedPreferences.getInstance();
    Map<String, double> balances = await getBalances();

    balances[currency] = (balances[currency] ?? 0.0) + amount; // Update balance

    await prefs.setString('balances', jsonEncode(balances)); // Store updated balances
  }

  static Future<Map<String, double>> getBalances() async {
    final prefs = await SharedPreferences.getInstance();
    String? balancesJson = prefs.getString('balances');

    if (balancesJson == null) {
      return {}; // Return empty if no balance stored
    }

    Map<String, dynamic> decoded = jsonDecode(balancesJson);
    return decoded.map((key, value) => MapEntry(key, value.toDouble())); // Ensure values are doubles
  }
}
