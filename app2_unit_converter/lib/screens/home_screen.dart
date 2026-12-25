import 'package:flutter/material.dart';

import 'converter_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Student Calculator'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.swap_horiz), text: 'Converter'),
              Tab(icon: Icon(Icons.school), text: 'CGPA'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ConverterTab(),
            Center(child: Text('CGPA calculator goes here')),
          ],
        ),
      ),
    );
  }
}