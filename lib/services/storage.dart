import 'package:packing_checklist/data/sample_items.dart';
import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 2 (Data). See docs/tasks/m2-data.md
// STUB: load() gives the sample items and save() does nothing yet.
// Other members can already call both; Member 2 makes them really save.
class Storage {
  static Future<List<PackItem>> load() async => sampleItems();

  static Future<void> save(List<PackItem> items) async {}
}
