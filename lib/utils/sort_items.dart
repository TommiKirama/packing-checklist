import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 3. Extension E2: Sort menu (the sorting logic).

// The four ways the list can be sorted.
enum SortBy { added, name, unpackedFirst, essentialFirst }

// Returns a sorted COPY. The real list (and the saved order) never changes.
// When two items are equal, they keep the order they were added in.
List<PackItem> sortItems(List<PackItem> items, SortBy by) {
  int compare(PackItem a, PackItem b) {
    switch (by) {
      case SortBy.added:
        return 0;
      case SortBy.name:
        return a.item.toLowerCase().compareTo(b.item.toLowerCase());
      case SortBy.unpackedFirst:
        return (a.packed ? 1 : 0) - (b.packed ? 1 : 0);
      case SortBy.essentialFirst:
        return (b.essential ? 1 : 0) - (a.essential ? 1 : 0);
    }
  }

  final copy = List.of(items);
  copy.sort((a, b) {
    final c = compare(a, b);
    return c != 0 ? c : items.indexOf(a) - items.indexOf(b);
  });
  return copy;
}
