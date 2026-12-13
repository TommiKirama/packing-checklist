import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 1. Extension E3: Stats card.
// Shows how much is packed and, most importantly, how many essential
// items are still not in the bag. Counts are worked out in build.
class StatsCard extends StatelessWidget {
  const StatsCard({super.key, required this.items, required this.label});

  final List<PackItem> items; // the items to count (one trip or all)
  final String label; // "All trips" or the trip name

  @override
  Widget build(BuildContext context) {
    final total = items.length;
    final packed = items.where((i) => i.packed).length;
    final essentialsLeft = items.where((i) => i.essential && !i.packed).length;
    final percent = total == 0 ? 0 : (packed * 100 / total).round();
    final scheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Column(
          children: [
            Text(label, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(height: 6),
            Row(
              children: [
                _stat(context, '$packed/$total', 'packed', scheme.primary),
                _stat(context, '$percent%', 'done', scheme.primary),
                _stat(
                  context,
                  '$essentialsLeft',
                  essentialsLeft == 1 ? 'essential left' : 'essentials left',
                  essentialsLeft > 0 ? Colors.red : Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(BuildContext context, String value, String label, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: color, fontWeight: FontWeight.bold),
          ),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
