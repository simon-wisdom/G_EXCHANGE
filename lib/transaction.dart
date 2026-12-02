class Transaction {
  final String description;
  final double amount;
  final String currency;
  final bool isCredit;
  final DateTime date;

  Transaction(this.description, this.amount, this.currency, this.isCredit, this.date);
}
