import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';

class ItemDetailScreen extends StatelessWidget {
  const ItemDetailScreen({
    super.key,
    required this.item,
    required this.allItems,
    required this.onChanged,
  });

  final PackItem item;
  final List<PackItem> allItems;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Item details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(item.item, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.numbers),
                  title: const Text('Quantity'),
                  trailing: Text(
                    '${item.qty}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                ListTile(
                  leading: Icon(
                    item.essential ? Icons.priority_high : Icons.low_priority,
                    color: item.essential ? Colors.red : null,
                  ),
                  title: const Text('Essential'),
                  trailing: Text(item.essential ? 'Yes' : 'No'),
                ),
                ListTile(
                  leading: const Icon(Icons.flight_takeoff),
                  title: const Text('Trip'),
                  trailing: Text(item.trip),
                ),
                ListTile(
                  leading: const Icon(Icons.inventory_2_outlined),
                  title: const Text('Packed'),
                  trailing: Text(item.packed ? 'Yes' : 'No'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}