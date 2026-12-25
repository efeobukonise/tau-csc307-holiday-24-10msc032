import 'package:flutter/material.dart';

import '../models/units.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab>
    with AutomaticKeepAliveClientMixin {
  final _controller = TextEditingController(text: '1');
  UnitCategory _category = unitCategories.first;
  Unit _from = unitCategories.first.units[0];
  Unit _to = unitCategories.first.units[1];

  // Keeps this tab's input when you switch tabs.
  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _selectCategory(UnitCategory category) {
    setState(() {
      _category = category;
      _from = category.units[0];
      _to = category.units[1];
    });
  }

  void _swapUnits() {
    setState(() {
      final oldFrom = _from;
      _from = _to;
      _to = oldFrom;
    });
  }

  String? _validate(String text) {
    if (text.trim().isEmpty) return 'Enter a value';
    final number = double.tryParse(text.trim());
    if (number == null || !number.isFinite) return 'Enter a valid number';
    if (number < 0 && !_category.allowsNegative) {
      return '${_category.name} cannot be negative';
    }
    return null;
  }

  String _format(double value) {
    final text = value.toStringAsFixed(4);
    if (double.parse(text) == 0) return '0';
    return text.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  Widget _unitDropdown(
    String label,
    Unit selected,
    ValueChanged<Unit> onSelected,
  ) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Unit>(
          value: selected,
          isExpanded: true,
          isDense: true,
          items: [
            for (final unit in _category.units)
              DropdownMenuItem(value: unit, child: Text(unit.name)),
          ],
          onChanged: (unit) {
            if (unit != null) onSelected(unit);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    final error = _validate(_controller.text);
    final result = error == null
        ? _format(
            convertUnit(double.parse(_controller.text.trim()), _from, _to),
          )
        : '--';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final category in unitCategories)
                    ChoiceChip(
                      label: Text(category.name),
                      selected: category == _category,
                      onSelected: (_) => _selectCategory(category),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Value',
                  errorText: error,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 16),
              _unitDropdown(
                'From',
                _from,
                (unit) => setState(() => _from = unit),
              ),
              IconButton(
                onPressed: _swapUnits,
                icon: const Icon(Icons.swap_vert),
                tooltip: 'Swap units',
              ),
              _unitDropdown(
                'To',
                _to,
                (unit) => setState(() => _to = unit),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Text('Result', style: theme.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(
                        result,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium,
                      ),
                      Text(_to.name),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}