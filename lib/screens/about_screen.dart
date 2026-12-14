import 'package:flutter/material.dart';

// OWNER: Member 2 (Data).
// Core spec 1: About screen that credits the group.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // A list of records: (name, matric). Week 4 style list of data.
  static const _members = [
    ('MUHAMMAD ZULNAZMI RAFIQI BIN AZHARY', '2311687'),
    ('MUHAMMAD QHUDZAIREE BIN ZAINOL ABIDIN', '2311963'),
    ("'ALI KARAMI BIN MAT SUKRI", '2312983'),
    ('MUHAMMAD IQBAL BIN ZULFIKRI', '2317077'),
  ];

  // First real letter of the name, so "'ALI" shows "A" in the avatar.
  static String _initial(String name) =>
      RegExp(r'[A-Za-z]').firstMatch(name)?.group(0) ?? '?';

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Icon(Icons.luggage, size: 72, color: scheme.primary),
          const SizedBox(height: 12),
          Text(
            'Packing Checklist',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          const Text(
            'Never leave your laptop charger at the hostel again.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Text('Group members', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: _members
                  .map(
                    (m) => ListTile(
                      leading: CircleAvatar(child: Text(_initial(m.$1))),
                      title: Text(m.$1),
                      subtitle: Text('Matric no. ${m.$2}'),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'CSCI 4311 Mobile Application Development\n'
            'Group Project, Topic 24\n'
            'Version 1.0.0',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
