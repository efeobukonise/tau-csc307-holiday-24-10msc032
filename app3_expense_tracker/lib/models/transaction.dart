enum TransactionType { income, expense }

const categories = ['Food', 'Transport', 'Data', 'Allowance', 'Other'];

class Transaction {
  final String title;
  final double amount;
  final TransactionType type;
  final String category;
  final DateTime date;

  const Transaction({
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  bool get isIncome => type == TransactionType.income;
}
