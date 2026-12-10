# Member 1: List

**MUHAMMAD ZULNAZMI RAFIQI BIN AZHARY (2311687)**

You own the main screen of the app: the list of items grouped by trip,
ticking items, search, and the trip-chips row with "2 of 3 packed". That
row is the **twist** of our topic. On Monday you add extension **E3 Stats card**.

| Your files | Grading sheet items |
|---|---|
| `lib/screens/checklist_screen.dart` | Core 1 (list screen), Core 2 (list in state), Core 3 (read list), Core 5 (search), the twist |
| `lib/widgets/stats_card.dart` (new, Monday) | Extension E3 |

Read `docs/PLAN.md` first for the git steps.

**You use other people's code** (it already exists as stubs, so you can
start straight away):
- `PackItem` and `Storage.load()` / `Storage.save()` from Member 2
- `ItemFormScreen` from Member 3 (pops a new `PackItem`, or null)
- `ItemDetailScreen` from Member 4 (pops `true` when the item is deleted)
- `TripChip` from Member 2

---

## Task 1: Friday 11 Dec (Milestone 1)

Wait until Member 2's model + sample data PR is merged (Friday noon), then:

```
git checkout main
git pull
git checkout -b m1-task1
```

### Step 1.1: The list screen

Replace everything in `lib/screens/checklist_screen.dart` with:

```dart
import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';
import 'package:packing_checklist/screens/item_detail_screen.dart';
import 'package:packing_checklist/screens/item_form_screen.dart';
import 'package:packing_checklist/services/storage.dart';

// OWNER: Member 1 (List).
// Core spec 1 (list screen), 2 (list of objects in state), 3 (read list).
class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  List<PackItem> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await Storage.load();
    setState(() {
      _items = items;
      _loading = false;
    });
  }

  void _save() => Storage.save(_items);

  // The Week 5 star toggle, now a checkbox: flip it, then save.
  void _togglePacked(PackItem i) {
    setState(() => i.packed = !i.packed);
    _save();
  }

  // Every trip name once, in the order first seen.
  List<String> get _trips => _items.map((i) => i.trip).toSet().toList();

  Future<void> _addItem() async {
    final item = await Navigator.push<PackItem>(
      context,
      MaterialPageRoute(builder: (_) => ItemFormScreen(trips: _trips)),
    );
    if (item == null) return; // user backed out
    setState(() => _items.add(item));
    _save();
  }

  Future<void> _openDetail(PackItem item) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ItemDetailScreen(
          item: item,
          allItems: _items,
          onChanged: () {
            setState(() {}); // redraw the list behind the detail page
            _save();
          },
        ),
      ),
    );
    if (deleted == true) {
      setState(() => _items.remove(item));
      _save();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Deleted "${item.item}"')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Packing Checklist')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addItem,
        icon: const Icon(Icons.add),
        label: const Text('Add item'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 88),
        children: _groupedTiles(_items),
      ),
    );
  }

  // Items grouped under a small header for each trip.
  List<Widget> _groupedTiles(List<PackItem> visible) {
    final tiles = <Widget>[];
    for (final trip in _trips.where((t) => visible.any((i) => i.trip == t))) {
      tiles.add(
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            trip,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
        ),
      );
      for (final i in visible.where((i) => i.trip == trip)) {
        tiles.add(_itemTile(i));
      }
    }
    return tiles;
  }

  Widget _itemTile(PackItem i) {
    return ListTile(
      leading: Checkbox(value: i.packed, onChanged: (_) => _togglePacked(i)),
      title: Text(
        i.item,
        style: i.packed
            ? const TextStyle(
                decoration: TextDecoration.lineThrough,
                color: Colors.grey,
              )
            : null,
      ),
      subtitle: Text('Qty ${i.qty}${i.essential ? ' · Essential' : ''}'),
      trailing: i.essential
          ? const Icon(Icons.priority_high, color: Colors.red)
          : null,
      onTap: () => _openDetail(i),
    );
  }
}
```

**What to understand:**
- `_items` is **the** list of objects in state (core item 2). Everything
  else in the app reads it or changes it through this screen.
- `initState` → `_load()`: reading storage takes a moment, so `_loading`
  shows a spinner until the items arrive.
- `_save()` is called after **every** change. Right now Member 2's
  `Storage.save` does nothing; when their Task 2 is merged it really saves,
  and you don't have to change anything.
- `_togglePacked` is the Week 5 star toggle: `setState`, flip the bool, save.
- `_addItem` and `_openDetail` are the Week 6 pattern: `Navigator.push`
  and **wait** (`await`) for the answer the next screen pops back.
- `_trips` uses `.toSet()` to remove duplicate trip names. The topic
  sheet asks for exactly this.
- `_groupedTiles` puts a small heading for each trip, then its items.

**Check it:** run the app. You see 5 items under 2 trip headings. Ticking
a checkbox crosses the item out. Tapping an item opens Member 4's detail
screen (a stub for now). "Add item" opens Member 3's form (a stub for now).

Commit after it works:
`git add .` then `git commit -m "List screen with items grouped by trip and tick to pack"`

Push, open a PR. Member 2 reviews it.

---

## Task 2: Saturday 12 – Sunday 13 Dec (Milestone 2)

```
git checkout main
git pull
git checkout -b m1-task2
```

### Step 2.1: Add the import and two fields

At the top of `checklist_screen.dart`, under the other imports, add:

```dart
import 'package:packing_checklist/widgets/trip_chip.dart';
```

Under `bool _loading = true;` add:

```dart
  String _query = ''; // what is typed in the search box
  String? _selectedTrip; // the tapped trip chip; null = every trip
```

### Step 2.2: Replace the whole `build` method

Replace your `build` method (from `@override Widget build` down to its
closing `}`) with:

```dart
  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // The twist: one chip per trip. Counts are worked out here, never stored.
    final trips = _trips;
    if (!trips.contains(_selectedTrip)) _selectedTrip = null; // trip deleted

    // Search + trip filter, applied every time you type.
    final q = _query.toLowerCase();
    final visible = _items.where((i) {
      final matchesTrip = _selectedTrip == null || i.trip == _selectedTrip;
      final matchesText =
          q.isEmpty ||
          i.item.toLowerCase().contains(q) ||
          i.trip.toLowerCase().contains(q);
      return matchesTrip && matchesText;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Packing Checklist')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addItem,
        icon: const Icon(Icons.add),
        label: const Text('Add item'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search items or trips',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          // Trip-chips row. Tap a chip to filter, tap it again to clear.
          SizedBox(
            height: 84,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: trips.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final t = trips[index];
                final total = _items.where((i) => i.trip == t).length;
                final packed = _items
                    .where((i) => i.trip == t && i.packed)
                    .length;
                return TripChip(
                  trip: t,
                  packed: packed,
                  total: total,
                  selected: _selectedTrip == t,
                  onTap: () => setState(
                    () => _selectedTrip = _selectedTrip == t ? null : t,
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: visible.isEmpty
                ? _emptyMessage()
                : ListView(
                    padding: const EdgeInsets.only(bottom: 88),
                    children: _groupedTiles(visible),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _emptyMessage() {
    final text = _items.isEmpty
        ? 'Nothing to pack yet.\nTap "Add item" to start a list.'
        : 'No items match your search.';
    return Center(child: Text(text, textAlign: TextAlign.center));
  }
```

**What to understand** (the viva will ask "where is the list filtered?"):
- **Search (core item 5):** every key press calls `setState` with the new
  `_query`, so `build` runs again and `visible` is worked out again. That's
  what "filters as you type" means.
- `visible` keeps an item only if it matches **both** the selected chip
  **and** the search text. `_items` itself is never changed by searching.
- **The twist:** for each trip `t`, two counts:
  `_items.where((i) => i.trip == t).length` (total) and the same with
  `&& i.packed`. They are worked out **inside `build`**, never stored, so
  ticking a box (`setState`) updates the chip straight away. The topic
  sheet says exactly this.
- Tapping a chip sets `_selectedTrip`; tapping the same chip again sets it
  back to `null` (all trips).
- `if (!trips.contains(_selectedTrip))`: if the last item of the selected
  trip is deleted, the filter switches itself off.

**Check it:**
1. Chips show "1 of 3 packed" and "1 of 2 packed".
2. Tick "Laptop charger": the chip changes to "2 of 3 packed" straight away.
3. Type "jersey" in search: only Sports jersey is left.
4. Tap the Futsal chip: only Futsal items. Tap it again: everything.
5. Search for "zzz": "No items match your search."

Commit, push, open a PR.

---

## Task 3: Monday 14 Dec (Extension E3 Stats card)

**You go first on Monday.** Members 3 and 4 both add small parts to your
file after you, so try to have this merged by **Monday 11 am**.

```
git checkout main
git pull
git checkout -b m1-e3-stats
```

### Step 3.1: Create `lib/widgets/stats_card.dart`

```dart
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
```

### Step 3.2: Show it on the list screen

In `checklist_screen.dart`:

1. Add the import:
   ```dart
   import 'package:packing_checklist/widgets/stats_card.dart';
   ```
2. In `build`, right after the `final visible = ...toList();` part, add:
   ```dart
       // E3 (Member 1): the stats card follows the selected trip chip.
       final statsItems = _selectedTrip == null
           ? _items
           : _items.where((i) => i.trip == _selectedTrip).toList();
   ```
3. In `body: Column(children: [`, add this as the **first** child, above
   the search box `Padding`:
   ```dart
             if (_items.isNotEmpty) // E3 (Member 1)
               StatsCard(items: statsItems, label: _selectedTrip ?? 'All trips'),
   ```

**What to understand:**
- "Adds real value" is what the grading sheet asks of an extension. The
  point of this app is not forgetting important things, so the card puts
  **essentials still unpacked** in red. It turns green at 0.
- `(packed * 100 / total).round()` gives a whole-number percent.
  `total == 0 ? 0 : ...` avoids dividing by zero.
- When a chip is selected, the card shows only that trip.

**Check it:** card shows "2/5 packed · 40% done · 2 essentials left". Tick
Laptop charger: "3/5 · 60% · 1 essential left". Tap the Futsal chip: "1/2".

Commit, push, open a PR, and **tell Member 3 when it's merged** so they can
start.

---

## Know your code (viva)

- "Where is the list filtered?" → `final visible = _items.where(...)` in `build`
- "Where is the twist count worked out?" → the two `.where(...).length` inside the chips row `itemBuilder`
- "Where is the list of objects held in state?" → `List<PackItem> _items` in `_ChecklistScreenState`
- "What happens when you tick a box?" → `_togglePacked`: `setState` flips `packed`, then `_save()`
- "How does a new item get into the list?" → `_addItem`: `Navigator.push` to the form, wait for the `PackItem` it pops, `_items.add`, `_save()`
