import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 2 (Data). See docs/tasks/m2-data.md
// STUB: two items so the list has something to show. Member 2 replaces
// these with the five items from the topic sheet.
List<PackItem> sampleItems() => [
      PackItem(
        item: 'Laptop charger',
        trip: 'Balik kampung, Dec',
        qty: 1,
        packed: false,
        essential: true,
      ),
      PackItem(
        item: 'Telekung / praying gear',
        trip: 'Balik kampung, Dec',
        qty: 1,
        packed: true,
        essential: true,
      ),
      PackItem(
        item: 'Ringgit cash',
        trip: 'Balik kampung, Dec',
        qty: 1,
        packed: false,
        essential: true,
      ),
      PackItem(
        item: 'Sports jersey',
        trip: 'Futsal tournament',
        qty: 2,
        packed: false,
        essential: false,
      ),
      PackItem(
        item: 'Toiletries pouch',
        trip: 'Futsal tournament',
        qty: 1,
        packed: true,
        essential: false,
      ),
    ];