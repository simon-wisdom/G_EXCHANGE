import 'package:flutter/material.dart';
import 'package:g_exchange/balance.dart';

class CurrencyExchangeScreen extends StatefulWidget {
  final Function(double, String, String, bool) updateBalance;

  const CurrencyExchangeScreen(this.updateBalance, {super.key});

  @override
  State<CurrencyExchangeScreen> createState() => _CurrencyExchangeScreenState();
}

class _CurrencyExchangeScreenState extends State<CurrencyExchangeScreen> {
  final TextEditingController amountController = TextEditingController();
  String fromCurrency = 'USD';
  String toCurrency = 'NGN';

  final Map<String, double> exchangeRates = {
    'USD_NGN': 1650.0,
    'GBP_NGN': 2100.0,
    'EUR_NGN': 1800.0,
    'NGN_USD': 1 / 1650.0,
    'NGN_GBP': 1 / 2100.0,
    'NGN_EUR': 1 / 1800.0,
  };

  Future<double> getCurrentBalance(String currency) async {
    Map<String, double> balances = await BalanceManager.getBalances();
    return balances[currency] ?? 0.0;
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> handleExchange() async {
    double amount = double.tryParse(amountController.text) ?? 0;

    if (amount <= 0) {
      _showMessage("Enter a valid positive amount.");
      return;
    }

    if (fromCurrency == toCurrency) {
      _showMessage("Cannot exchange to the same currency.");
      return;
    }

    if (!exchangeRates.containsKey('${fromCurrency}_$toCurrency')) {
      _showMessage("Invalid exchange pair.");
      return;
    }

    double currentBalance = await getCurrentBalance(fromCurrency);
    if (amount > currentBalance) {
      _showMessage("Insufficient balance in $fromCurrency.");
      return;
    }

    double rate = exchangeRates['${fromCurrency}_$toCurrency']!;
    double receivedAmount = (amount * rate * 0.9); // 10% fee
    await BalanceManager.updateBalance(fromCurrency, -amount);
    await BalanceManager.updateBalance(toCurrency, receivedAmount);

    widget.updateBalance(-amount, fromCurrency, "Exchanged to $toCurrency", false);
    widget.updateBalance(receivedAmount, toCurrency, "Received from $fromCurrency", true);

    _showMessage("Exchanged $amount $fromCurrency → ${receivedAmount.toStringAsFixed(2)} $toCurrency");

    amountController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("From Currency:", style: TextStyle(fontWeight: FontWeight.bold)),
          DropdownButton<String>(
            value: fromCurrency,
            items: ['USD', 'NGN', 'GBP', 'EUR'].map((String currency) {
              return DropdownMenuItem<String>(value: currency, child: Text(currency));
            }).toList(),
            onChanged: (value) {
              setState(() => fromCurrency = value!);
            },
          ),
          const SizedBox(height: 10),
          const Text("To Currency:", style: TextStyle(fontWeight: FontWeight.bold)),
          DropdownButton<String>(
            value: toCurrency,
            items: ['USD', 'NGN', 'GBP', 'EUR'].map((String currency) {
              return DropdownMenuItem<String>(value: currency, child: Text(currency));
            }).toList(),
            onChanged: (value) {
              setState(() => toCurrency = value!);
            },
          ),
          const SizedBox(height: 10),
          TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Enter amount",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton(
              onPressed: handleExchange,
              child: const Text("Exchange"),
            ),
          ),
        ],
      ),
    );
  }
}
