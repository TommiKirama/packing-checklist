import 'package:flutter/material.dart';
import 'package:packing_checklist/shell_screen.dart';

void main() => runApp(const PackingChecklistApp());

class PackingChecklistApp extends StatelessWidget {
  const PackingChecklistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Packing Checklist',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ShellScreen(),
    );
  }
}
