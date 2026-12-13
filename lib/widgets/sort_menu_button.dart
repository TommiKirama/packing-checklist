import 'package:flutter/material.dart';
import 'package:packing_checklist/utils/sort_items.dart';

// OWNER: Member 3. Extension E2: Sort menu (the button in the app bar).
class SortMenuButton extends StatelessWidget {
  const SortMenuButton({
    super.key,
    required this.value,
    required this.onSelected,
  });

  final SortBy value; // the sort that is on now (shown as selected)
  final ValueChanged<SortBy> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<SortBy>(
      icon: const Icon(Icons.sort),
      tooltip: 'Sort',
      initialValue: value,
      onSelected: onSelected,
      itemBuilder: (_) => const [
        PopupMenuItem(value: SortBy.added, child: Text('Order added')),
        PopupMenuItem(value: SortBy.name, child: Text('Name A–Z')),
        PopupMenuItem(
          value: SortBy.unpackedFirst,
          child: Text('Unpacked first'),
        ),
        PopupMenuItem(
          value: SortBy.essentialFirst,
          child: Text('Essentials first'),
        ),
      ],
    );
  }
}
