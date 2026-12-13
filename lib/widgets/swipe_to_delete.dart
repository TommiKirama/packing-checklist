import 'package:flutter/material.dart';

// OWNER: Member 4. Extension E4: Swipe to delete (the swipe itself).
// Wrap any list tile in this. Swiping left shows a red bin and then calls
// onDeleted. The Undo is handled by the list screen, which owns the list.
class SwipeToDelete extends StatelessWidget {
  const SwipeToDelete({
    super.key,
    required this.dismissKey,
    required this.onDeleted,
    required this.child,
  });

  final Key dismissKey; // must be unique per item, e.g. ObjectKey(item)
  final VoidCallback onDeleted;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: dismissKey,
      direction: DismissDirection.endToStart, // right-to-left only
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => onDeleted(),
      child: child,
    );
  }
}
