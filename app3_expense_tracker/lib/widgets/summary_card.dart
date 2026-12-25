import 'package:flutter/material.dart';

import '../utils/formatters.dart';

class SummaryCard extends StatelessWidget {
  final double income;
  final double expenses;

  const SummaryCard({super.key, required this.income, required this.expenses});

  Widget _amount(String label, double value, TextStyle? style) {
    return Column(
      children: [
        Text(label),
        // Shrinks large amounts so they never overflow.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(formatNaira(value), style: style),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _amount('Balance', income - expenses, theme.textTheme.displaySmall),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _amount(
                    'Income',
                    income,
                    theme.textTheme.titleMedium?.copyWith(
                      color: Colors.green.shade700,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _amount(
                    'Expenses',
                    expenses,
                    theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
