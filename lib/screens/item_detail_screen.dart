import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';
import 'package:packing_checklist/screens/item_form_screen.dart';
import 'package:packing_checklist/widgets/trip_chip.dart';

class ItemDetailScreen extends StatefulWidget {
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
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  PackItem get item => widget.item;

  void _togglePacked() {
    setState(() => item.packed = !item.packed);
    widget.onChanged();
  }

  Future<void> _edit() async {
    final trips = widget.allItems.map((i) => i.trip).toSet().toList();
    final edited = await Navigator.push<PackItem>(
      context,
      MaterialPageRoute(
        builder: (_) => ItemFormScreen(item: item, trips: trips),
      ),
    );
    if (edited == null) return;
    setState(() => item.updateFrom(edited));
    widget.onChanged();
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete item?'),
        content: Text('"${item.item}" will be removed from ${item.trip}.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true && mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final onTrip = widget.allItems.where((i) => i.trip == item.trip);
    final total = onTrip.length;
    final packedCount = onTrip.where((i) => i.packed).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Item details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit',
            onPressed: _edit,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(item.item, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          TripChip(
            trip: item.trip,
            packed: packedCount,
            total: total,
            showBar: true,
          ),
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
                CheckboxListTile(
                  secondary: const Icon(Icons.inventory_2_outlined),
                  title: const Text('Packed'),
                  value: item.packed,
                  onChanged: (_) => _togglePacked(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete this item'),
            style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
            onPressed: _delete,
          ),
        ],
      ),
    );
  }
}
