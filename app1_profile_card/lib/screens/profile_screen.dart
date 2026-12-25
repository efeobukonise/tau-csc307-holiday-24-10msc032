import 'package:flutter/material.dart';

import '../models/student.dart';
import '../widgets/profile_header.dart';
import '../widgets/contact_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Digital ID')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProfileHeader(student: currentStudent),
                                SizedBox(height: 16),
                ContactSection(student: currentStudent),
              ],
            ),
          ),
        ),
      ),
    );
  }
}