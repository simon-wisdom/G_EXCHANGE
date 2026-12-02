import 'package:flutter/material.dart';
import 'deposit.dart';
import 'withdraw.dart';
import 'exchange.dart';
import 'transaction.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<Map<String, dynamic>> currencies = [
    {'code': 'NGN', 'balance': 0.00, 'color': Colors.green.shade700}
  ];
  List<Transaction> transactions = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  void updateBalance(double amount, String currency, String description, bool isCredit) {
    setState(() {
      bool exists = currencies.any((c) => c['code'] == currency);
      if (!exists) {
        currencies.add({'code': currency, 'balance': 0.00, 'color': Colors.grey.shade700});
      }
      for (var c in currencies) {
        if (c['code'] == currency) {
          c['balance'] += amount;
        }
      }
      transactions.insert(0, Transaction(description, amount, currency, isCredit, DateTime.now()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("G-Exchange"),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Theme.of(context).colorScheme.primary,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Theme.of(context).colorScheme.primary,
          tabs: const [
            Tab(text: 'Home'),
            Tab(text: 'Withdraw'),
            Tab(text: 'Deposit'),
            Tab(text: 'Exchange'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildHomeTab(),
          WithdrawScreen(updateBalance),
          DepositScreen(updateBalance),
          CurrencyExchangeScreen(updateBalance),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Your Balances",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              )),
          const SizedBox(height: 10),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: currencies.length,
              itemBuilder: (context, index) {
                return BalanceCard(
                  currency: currencies[index]['code'],
                  balance: currencies[index]['balance'] ?? 0.00,
                  color: currencies[index]['color'],
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Text("Quick Access",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              )),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildServiceCard(Icons.card_giftcard, 'Gift Cards'),
              _buildServiceCard(Icons.phone_android, 'Airtime'),
              _buildServiceCard(Icons.receipt, 'Bills'),
              _buildServiceCard(Icons.currency_bitcoin, 'Crypto'),
            ],
          ),
          const SizedBox(height: 20),
          Text("Recent Transactions",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              )),
          const SizedBox(height: 10),
          Expanded(
            child: transactions.isEmpty
                ? const Center(child: Text("No history yet", style: TextStyle(fontSize: 16)))
                : ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final tx = transactions[index];
                return TransactionItem(tx: tx);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(IconData icon, String label) {
    return ElevatedButton(
      onPressed: () {
        // Navigation or logic goes here
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

class BalanceCard extends StatelessWidget {
  final String currency;
  final double balance;
  final Color color;

  const BalanceCard({
    super.key,
    required this.currency,
    required this.balance,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.8),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(currency, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(balance.toStringAsFixed(2), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class TransactionItem extends StatelessWidget {
  final Transaction tx;

  const TransactionItem({super.key, required this.tx});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(tx.isCredit ? Icons.arrow_downward : Icons.arrow_upward,
          color: tx.isCredit ? Colors.green : Colors.red),
      title: Text(tx.description, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text("${tx.currency} ${tx.amount.toStringAsFixed(2)}"),
      trailing: Text(tx.date.toString().split(' ')[0]),
    );
  }
}
