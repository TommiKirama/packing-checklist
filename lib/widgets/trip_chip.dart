import 'package:flutter/material.dart';

// OWNER: Member 2 (Data). See docs/tasks/m2-data.md
// STUB: a plain chip. Member 2 builds the real custom widget.
// The constructor below is agreed, so do not change its parameters.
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

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text('$trip · $packed of $total packed'),
      onPressed: onTap,
    );
  }
}
