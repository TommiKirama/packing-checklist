import 'package:flutter/material.dart';

// OWNER: Member 2 (Data).
// Core spec 7: one custom widget reused in 2 places.
//   1. The trip-chips row on the list screen (Member 1, tap to filter).
//   2. The item detail screen, with showBar: true (Member 4).
// It only displays the counts. Whoever uses it works the counts out
// inside build() and passes them in. They are never stored.
class TripChip extends StatelessWidget {
  const TripChip({
    super.key,
    required this.trip,
    required this.packed,
    required this.total,
    this.selected = false,
    this.showBar = false,
    this.onTap,
  });

  final String trip;
  final int packed;
  final int total;
  final bool selected;
  final bool showBar;
  final VoidCallback? onTap;

  bool get allPacked => total > 0 && packed == total;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = selected ? scheme.primaryContainer : scheme.surfaceContainerHigh;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    allPacked ? Icons.check_circle : Icons.luggage_outlined,
                    size: 18,
                    color: allPacked ? Colors.green : scheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      trip,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text('$packed of $total packed'),
              if (showBar) ...[
                const SizedBox(height: 8),
                // The Water Tracker bar: packed / total.
                LinearProgressIndicator(
                  value: total == 0 ? 0 : packed / total,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
