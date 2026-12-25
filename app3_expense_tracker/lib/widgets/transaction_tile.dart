import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../utils/formatters.dart';

const _categoryIcons = {
  'Food': Icons.restaurant,
  'Transport': Icons.directions_bus,
  'Data': Icons.wifi,
  'Allowance': Icons.payments_outlined,
  'Other': Icons.category_outlined,
};

class TransactionTile extends StatelessWidget {
  final Transaction transaction;

  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.isIncome;
    return ListTile(
      leading: CircleAvatar(
        child: Icon(_categoryIcons[transaction.category] ?? Icons.category),
      ),
      title: Text(
        transaction.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '${transaction.category} • ${formatDate(transaction.date)}',
      ),
      trailing: Text(
        '${isIncome ? '+' : '-'}${formatNaira(transaction.amount)}',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: isIncome
              ? Colors.green.shade700
              : Theme.of(context).colorScheme.error,
        ),
      ),
    );
  }
}
