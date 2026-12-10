import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 4 (Detail + Nav). See docs/tasks/m4-detail-nav.md
// STUB: Member 4 builds the real detail screen.
// Agreed contract (do not change):
//   - item      -> the real object from the list (edit it in place)
//   - allItems  -> the whole list, to count items on the same trip
//   - onChanged -> call after any change; the list screen redraws + saves
//   - pops true when the item should be deleted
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
      body: Center(child: Text('Detail screen for "${item.item}": Member 4')),
    );
  }
}
