String formatNaira(double amount) {
  final parts = amount.abs().toStringAsFixed(2).split('.');
  // Adds a comma after every three digits, e.g. 12,500.
  final whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+$)'),
    (_) => ',',
  );
  final sign = amount < 0 ? '-' : '';
  return '$sign₦$whole.${parts[1]}';
}

String formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}
