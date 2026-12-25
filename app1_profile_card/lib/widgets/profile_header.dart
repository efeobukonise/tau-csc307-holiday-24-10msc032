import 'package:flutter/material.dart';

import '../models/student.dart';

class ProfileHeader extends StatelessWidget {
  final Student student;

  const ProfileHeader({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: 52,
              backgroundColor: colors.primary,
              child: Text(
                student.initials,
                style: TextStyle(fontSize: 36, color: colors.onPrimary),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              student.fullName,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(student.matricNumber, style: theme.textTheme.titleMedium),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(label: Text(student.department)),
                Chip(label: Text(student.level)),
              ],
            ),
            const SizedBox(height: 16),
            Text(student.bio, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
