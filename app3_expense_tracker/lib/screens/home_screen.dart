import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../widgets/filter_bar.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> _transactions = [];
  TransactionType? _typeFilter;
  String _categoryFilter = allCategories;

  List<Transaction> get _visibleTransactions {
    return _transactions.where((transaction) {
      final matchesType =
          _typeFilter == null || transaction.type == _typeFilter;
      final matchesCategory =
          _categoryFilter == allCategories ||
          transaction.category == _categoryFilter;
      return matchesType && matchesCategory;
    }).toList();
  }

  double _total(TransactionType type) {
    return _transactions
        .where((transaction) => transaction.type == type)
        .fold(0.0, (sum, transaction) => sum + transaction.amount);
  }

  void _addTransaction(Transaction transaction) {
    setState(() {
      _transactions.add(transaction);
      // Newest first.
      _transactions.sort((a, b) => b.date.compareTo(a.date));
    });
  }
  void _deleteTransaction(Transaction transaction) {
    setState(() => _transactions.remove(transaction));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${transaction.title} deleted'),
          showCloseIcon: true,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => _addTransaction(transaction),
          ),
        ),
      );
  }
  Future<void> _openAddScreen() async {
    final added = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (added != null && mounted) _addTransaction(added);
  }

  Widget _buildHeader(bool isEmpty) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SummaryCard(
            income: _total(TransactionType.income),
            expenses: _total(TransactionType.expense),
          ),
          const SizedBox(height: 16),
          FilterBar(
            type: _typeFilter,
            category: _categoryFilter,
            onTypeChanged: (type) => setState(() => _typeFilter = type),
            onCategoryChanged: (category) {
              setState(() => _categoryFilter = category);
            },
          ),
          if (isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 48),
              child: Text(
                'No transactions to show',
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleTransactions;
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 88),
            // Item 0 is the header, so transactions start at 1.
            itemCount: visible.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) return _buildHeader(visible.isEmpty);
              final transaction = visible[index - 1];
                            return Dismissible(
                key: ObjectKey(transaction),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Theme.of(context).colorScheme.error,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  child: Icon(
                    Icons.delete,
                    color: Theme.of(context).colorScheme.onError,
                  ),
                ),
                onDismissed: (_) => _deleteTransaction(transaction),
                child: TransactionTile(transaction: transaction),
              );
            },
          ),
        ),
      ),
    );
  }
}