import 'package:flutter/material.dart';

// OWNER: Member 2 (Data). See docs/tasks/m2-data.md
// STUB: Member 2 builds the real About screen.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Center(child: Text('About screen: Member 2')),
    );
  }
}
