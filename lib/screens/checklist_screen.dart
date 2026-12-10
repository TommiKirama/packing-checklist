import 'package:flutter/material.dart';

// OWNER: Member 1 (List). See docs/tasks/m1-list.md
// STUB: Member 1 builds the real list screen.
class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Packing Checklist')),
      body: const Center(child: Text('List screen: Member 1')),
    );
  }
}
