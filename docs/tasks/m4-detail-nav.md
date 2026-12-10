# Member 4: Detail + Navigation

**MUHAMMAD IQBAL BIN ZULFIKRI (2317077)**

You own how the user moves around the app (the bottom nav), the detail
screen for one item, delete with a confirm dialog, and the edit button. On
Monday you add extension **E4 Swipe to delete + Undo**.

| Your files | Grading sheet items |
|---|---|
| `lib/shell_screen.dart` | Core 1: screens connected by bottom nav (Week 6) |
| `lib/screens/item_detail_screen.dart` | Core 1 (detail screen), Core 3 (read one, update, delete with confirm), twist progress bar |
| `lib/widgets/swipe_to_delete.dart` (new, Monday) | Extension E4 |

Read `docs/PLAN.md` first for the git steps.

**The agreed contract for your detail screen** (Member 1 already calls it
this way, so don't change it):
- `item`: the **real** object from the list. Change it directly.
- `allItems`: the whole list, so you can count items on the same trip.
- `onChanged`: call it after **any** change. Member 1's list redraws and saves.
- Pop `true` when the item should be deleted. Member 1 removes it from the list.

---

## Task 1: Friday 11 Dec (Milestone 1)

```
git checkout main
git pull
git checkout -b m4-task1
```

### Step 1.1: Bottom nav

Replace everything in `lib/shell_screen.dart` with:

```dart
import 'package:flutter/material.dart';
import 'package:packing_checklist/screens/about_screen.dart';
import 'package:packing_checklist/screens/checklist_screen.dart';

// OWNER: Member 4 (Detail + Nav).
// Week 6 bottom-nav shell, same shape as Campus Buddy KICT.
// Checklist and About are tabs; detail and the form open with Navigator.push.
class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: const [ChecklistScreen(), AboutScreen()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist),
            label: 'Checklist',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
```

**What to understand:**
- This is the `ShellScreen` from Campus Buddy KICT with two tabs instead of three.
- `IndexedStack` keeps **both** screens alive and shows only one. So when
  you switch to About and back, the list keeps its search text and scroll
  position.
- How the 4 screens connect (core item 1): **list** and **About** are tabs.
  **Detail** and the **form** are opened with `Navigator.push`.

Commit: `git add .` then `git commit -m "Bottom nav with Checklist and About tabs"`

### Step 1.2: Detail screen, read-only for now

Replace everything in `lib/screens/item_detail_screen.dart` with:

```dart
import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 4 (Detail + Nav).
// Core spec 1 (detail screen) and 3 (read one item).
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
```

**What to understand:** the topic sheet says "the detail screen shows qty,
essential flag and trip". Each is one `ListTile` inside a `Card`.

**Check it:** run the app. The bottom nav has Checklist and About. Tap an
item (once Member 1's list is merged): its details show. Back returns.

Commit, push, open a PR. Member 1 reviews it.

---

## Task 2: Saturday 12 – Sunday 13 Dec (Milestone 2)

You need Member 2's `updateFrom` and Member 3's form (both from Friday).

```
git checkout main
git pull
git checkout -b m4-task2
```

### Step 2.1: Edit, delete with confirm, tick, progress bar

Replace everything in `lib/screens/item_detail_screen.dart` with:

```dart
import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';
import 'package:packing_checklist/screens/item_form_screen.dart';
import 'package:packing_checklist/widgets/trip_chip.dart';

// OWNER: Member 4 (Detail + Nav).
// Core spec 1 (detail screen) and 3 (Read one, Update, Delete).
// It gets the real item object plus the whole list, so the trip bar can
// count every item on the same trip. onChanged tells the list screen to
// setState and save. Pops true when the item should be deleted.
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
    // Same two counts as the chips row, worked out here in build.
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
          // The custom widget again, this time with the progress bar.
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
```

**What to understand** (you will be asked "where is delete confirmation shown?"):
- It's now a `StatefulWidget`, because the screen must redraw itself after
  an edit or a tick (`setState`).
- **Delete (core item 3):** `showDialog` waits for the user's answer.
  Cancel pops `false`, Delete pops `true`. Only if it's `true` does the
  screen pop `true` back to Member 1's list, which removes the item. The
  grading sheet checks: **"Can the delete be cancelled from the dialog?"**
- `mounted` checks the screen is still open before using `context` after an `await`.
- **Edit (core item 3):** opens Member 3's form in edit mode. If the user
  saves, `item.updateFrom(edited)` copies the new values into the **same**
  object that's in the list, then `onChanged()` makes the list redraw and save.
- **The twist, second read:** the same two counts as Member 1's chips, for
  this item's trip, shown with Member 2's `TripChip` and `showBar: true`.
  That's the "custom widget reused in 2 places" (core item 7).

**Check it:**
1. Tap Laptop charger: the bar shows "1 of 3 packed". Tick **Packed**:
   "2 of 3" and the bar grows. Go back: the list chip also says "2 of 3".
2. Pencil → change qty to 3 → **Save changes**: detail shows 3. Back: the list too.
3. **Delete this item** → **Cancel**: still there. Again → **Delete**: gone
   from the list, with a "Deleted" message.

Commit, push, open a PR.

---

## Task 3: Monday 14 Dec (Extension E4 Swipe to delete + Undo)

**Wait until Member 3's E2 is merged** (you're last on Monday). You edit
Member 1's file too, and pulling first avoids conflicts.

```
git checkout main
git pull
git checkout -b m4-e4-swipe
```

### Step 3.1: Create `lib/widgets/swipe_to_delete.dart`

```dart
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
```

### Step 3.2: Connect it to the list screen (Member 1's file)

In `lib/screens/checklist_screen.dart`, make **only** these three changes:

1. Add the import at the top:
   ```dart
   import 'package:packing_checklist/widgets/swipe_to_delete.dart';
   ```
2. Right **above** the line `// Every trip name once, in the order first seen.`, add:
   ```dart
     // E4 (Member 4): swipe removes the item at once; Undo puts it back
     // in the same place.
     void _swipeDelete(PackItem item) {
       final index = _items.indexOf(item);
       setState(() => _items.remove(item));
       _save();
       ScaffoldMessenger.of(context)
         ..hideCurrentSnackBar()
         ..showSnackBar(
           SnackBar(
             content: Text('Deleted "${item.item}"'),
             action: SnackBarAction(
               label: 'Undo',
               onPressed: () {
                 setState(() => _items.insert(index, item));
                 _save();
               },
             ),
           ),
         );
     }

   ```
3. In `_itemTile`, wrap the `ListTile` in your widget. Change the start
   from `return ListTile(` to:
   ```dart
       return SwipeToDelete(
         // E4 (Member 4)
         dismissKey: ObjectKey(i),
         onDeleted: () => _swipeDelete(i),
         child: ListTile(
   ```
   and at the end of `_itemTile`, change the closing `);` to `),` and
   add one more `);` after it, so the end looks like:
   ```dart
         onTap: () => _openDetail(i),
         ),
       );
     }
   ```
   Then run `dart format lib` to tidy the spacing.

**What to understand:**
- `Dismissible` is Flutter's swipe-away widget. It needs a `key` that is
  unique for each item. `ObjectKey(i)` uses the item object itself.
- **Undo:** before removing, `_swipeDelete` remembers the item and its
  `index`. If Undo is tapped, `_items.insert(index, item)` puts it back in
  the same place, then saves again.
- `..hideCurrentSnackBar()..showSnackBar(...)`: the `..` (cascade) calls
  two methods on the same messenger. Hiding first stops snackbars piling
  up if you swipe several items quickly.
- Why there's **no** confirm dialog here: Undo is the safety net. Core
  item 3's "delete with confirm" is still on your detail screen.

**Check it:** swipe Laptop charger to the left: it's gone and the chip
says "1 of 2 packed". Tap **Undo**: it's back in the same place, "1 of 3".
Swipe, wait for the message to go, stop the app fully, run again: still gone.

Commit, push, open a PR.

---

## Know your code (viva)

- "Where is delete confirmation shown?" → `_delete()` in `item_detail_screen.dart`: `showDialog` with Cancel / Delete
- "How do the screens connect?" → bottom nav in `shell_screen.dart` (`IndexedStack` + `NavigationBar`); detail and form with `Navigator.push`
- "How does an edit reach the list?" → `item.updateFrom(edited)` changes the same object, then `onChanged()` makes the list `setState` and save
- "How does Undo know where to put the item back?" → `_swipeDelete` saves `index` before removing, then `_items.insert(index, item)`
