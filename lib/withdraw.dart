import 'package:flutter/material.dart';
import 'package:g_exchange/balance.dart';

class WithdrawScreen extends StatefulWidget {
  final Function(double, String, String, bool) updateBalance;

  const WithdrawScreen(this.updateBalance, {super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  final TextEditingController _amountController = TextEditingController();
  String selectedCurrency = "NGN";

  Future<void> withdrawAmount() async {
    double amount = double.tryParse(_amountController.text) ?? 0;

    if (amount <= 0) {
      _showMessage("Enter a valid positive amount.");
      return;
    }

    double currentBalance = await BalanceManager.getBalance(selectedCurrency);

    if (amount > currentBalance) {
      _showMessage("Insufficient funds.");
      return;
    }

    await BalanceManager.updateBalance(selectedCurrency, -amount);
    widget.updateBalance(-amount, selectedCurrency, "Withdraw", false);

    _showMessage("Withdrew $amount $selectedCurrency successfully.");
    _amountController.clear();
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Enter amount to withdraw",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          DropdownButton<String>(
            value: selectedCurrency,
            items: ["NGN", "USD", "GBP", "EUR"].map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() => selectedCurrency = newValue!);
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: withdrawAmount,
            child: const Text("Withdraw"),
          ),
        ],
      ),
    );
  }
}
