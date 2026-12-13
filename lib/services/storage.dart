import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:packing_checklist/data/sample_items.dart';
import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 2 (Data).
// Core spec 4: data survives a full restart (shared_preferences).
// The whole list is stored as one JSON string under one key.
class Storage {
  static const _key = 'pack_items';

  static Future<List<PackItem>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString(_key);
    if (text == null) return sampleItems(); // first run: dummy data
    final list = jsonDecode(text) as List<dynamic>;
    return list
        .map((m) => PackItem.fromJson(m as Map<String, dynamic>))
        .toList();
  }

  static Future<void> save(List<PackItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final text = jsonEncode(items.map((i) => i.toJson()).toList());
    await prefs.setString(_key, text);
  }
}
