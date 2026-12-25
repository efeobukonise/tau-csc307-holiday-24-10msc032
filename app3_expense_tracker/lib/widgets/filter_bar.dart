import 'package:flutter/material.dart';

import '../models/transaction.dart';

const allCategories = 'All categories';

class FilterBar extends StatelessWidget {
  final TransactionType? type;
  final String category;
  final ValueChanged<TransactionType?> onTypeChanged;
  final ValueChanged<String> onCategoryChanged;

  const FilterBar({
    super.key,
    required this.type,
    required this.category,
    required this.onTypeChanged,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<TransactionType?>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: null, label: Text('All')),
            ButtonSegment(value: TransactionType.income, label: Text('Income')),
            ButtonSegment(
              value: TransactionType.expense,
              label: Text('Expense'),
            ),
          ],
          selected: {type},
          onSelectionChanged: (selection) => onTypeChanged(selection.first),
        ),
        const SizedBox(height: 8),
        DropdownButton<String>(
          value: category,
          isExpanded: true,
          items: [
            for (final name in [allCategories, ...categories])
              DropdownMenuItem(value: name, child: Text(name)),
          ],
          onChanged: (name) {
            if (name != null) onCategoryChanged(name);
          },
        ),
      ],
    );
  }
}
