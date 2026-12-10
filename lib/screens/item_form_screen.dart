import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 3 (Form). See docs/tasks/m3-form.md
// STUB: Member 3 builds the real add/edit form.
// Agreed contract (do not change):
//   - item == null  -> add mode;  item != null -> edit mode
//   - trips         -> existing trip names, offered as quick picks
//   - pops a new PackItem when saved, or nothing (null) when cancelled
class ItemFormScreen extends StatelessWidget {
  const ItemFormScreen({super.key, this.item, this.trips = const []});

  final PackItem? item;
  final List<String> trips;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item == null ? 'Add item' : 'Edit item')),
      body: const Center(child: Text('Form screen: Member 3')),
    );
  }
}
