import 'package:flutter/material.dart';

import '../models/course.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _unitsController = TextEditingController();
  final List<Course> _courses = [];
  String _grade = 'A';

  // Keeps the course list when you switch tabs.
  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _nameController.dispose();
    _unitsController.dispose();
    super.dispose();
  }

  String? _validateName(String? text) {
    if (text == null || text.trim().isEmpty) return 'Enter a course';
    return null;
  }

  String? _validateUnits(String? text) {
    if (text == null || text.trim().isEmpty) return 'Enter units';
    final units = int.tryParse(text.trim());
    if (units == null) return 'Whole numbers only';
    if (units < 1 || units > 10) return 'Use 1 to 10';
    return null;
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _courses.add(
        Course(
          name: _nameController.text.trim(),
          units: int.parse(_unitsController.text.trim()),
          grade: _grade,
        ),
      );
    });
    _nameController.clear();
    _unitsController.clear();
  }

  void _removeCourse(int index) {
    setState(() => _courses.removeAt(index));
  }

  Widget _buildSummary(ThemeData theme) {
    final totalUnits = _courses.fold(0, (sum, course) => sum + course.units);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Your GPA', style: theme.textTheme.titleMedium),
            Text(
              calculateGpa(_courses).toStringAsFixed(2),
              style: theme.textTheme.displaySmall,
            ),
            Text('${_courses.length} courses, $totalUnits units'),
          ],
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Course (e.g. CSC 307)',
              border: OutlineInputBorder(),
            ),
            validator: _validateName,
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _unitsController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Credit units',
                    border: OutlineInputBorder(),
                  ),
                  validator: _validateUnits,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Grade',
                    border: OutlineInputBorder(),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _grade,
                      isExpanded: true,
                      isDense: true,
                      items: [
                        for (final grade in gradePoints.keys)
                          DropdownMenuItem(value: grade, child: Text(grade)),
                      ],
                      onChanged: (grade) {
                        if (grade != null) setState(() => _grade = grade);
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _addCourse,
            icon: const Icon(Icons.add),
            label: const Text('Add course'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSummary(Theme.of(context)),
              const SizedBox(height: 16),
              _buildForm(),
              const SizedBox(height: 16),
              for (var i = 0; i < _courses.length; i++)
                Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(_courses[i].grade)),
                    title: Text(_courses[i].name),
                    subtitle: Text('${_courses[i].units} units'),
                    trailing: IconButton(
                      onPressed: () => _removeCourse(i),
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Remove course',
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
