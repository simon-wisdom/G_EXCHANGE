import 'package:flutter/material.dart';
import 'package:g_exchange/balance.dart';

class DepositScreen extends StatefulWidget {
  final Function(double, String, String, bool) updateBalance;

  const DepositScreen(this.updateBalance, {super.key});

  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen> {
  final TextEditingController _amountController = TextEditingController();
  String selectedCurrency = "NGN";

  Future<void> depositAmount() async {
    double amount = double.tryParse(_amountController.text) ?? 0;

    if (amount <= 0) {
      _showMessage("Enter a valid positive amount.");
      return;
    }

    double currentBalance = await BalanceManager.getBalance(selectedCurrency);
    double newBalance = currentBalance + amount;

    await BalanceManager.updateBalance(selectedCurrency, amount);

    widget.updateBalance(amount, selectedCurrency, "Deposit", true);
    _showMessage("Deposited $amount $selectedCurrency successfully.");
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
              labelText: "Enter deposit amount",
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
            onPressed: depositAmount,
            child: const Text("Deposit"),
          ),
        ],
      ),
    );
  }
}
