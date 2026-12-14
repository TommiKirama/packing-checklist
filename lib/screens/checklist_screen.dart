import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';
import 'package:packing_checklist/screens/item_detail_screen.dart';
import 'package:packing_checklist/screens/item_form_screen.dart';
import 'package:packing_checklist/services/storage.dart';
import 'package:packing_checklist/widgets/trip_chip.dart';
import 'package:packing_checklist/widgets/stats_card.dart';
import 'package:packing_checklist/utils/sort_items.dart';
import 'package:packing_checklist/widgets/sort_menu_button.dart';
import 'package:packing_checklist/widgets/swipe_to_delete.dart';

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
  String _query = ''; // what is typed in the search box
  String? _selectedTrip; // the tapped trip chip; null = every trip
  SortBy _sortBy = SortBy.added; // E2 (Member 3)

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

    // E3 (Member 1): the stats card follows the selected trip chip.
    final statsItems = _selectedTrip == null
        ? _items
        : _items.where((i) => i.trip == _selectedTrip).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Packing Checklist'),
        actions: [
          // E2 (Member 3): sort menu.
          SortMenuButton(
            value: _sortBy,
            onSelected: (s) => setState(() => _sortBy = s),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addItem,
        icon: const Icon(Icons.add),
        label: const Text('Add item'),
      ),
      body: Column(
        children: [
          if (_items.isNotEmpty) // E3 (Member 1)
            StatsCard(items: statsItems, label: _selectedTrip ?? 'All trips'),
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
                    children: _groupedTiles(sortItems(visible, _sortBy)),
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
    return SwipeToDelete(
      // E4 Member 4
      dismissKey: ObjectKey(i),
      onDeleted: () => _swipeDelete(i),
      child: ListTile(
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
      ),
    );
  }
}
