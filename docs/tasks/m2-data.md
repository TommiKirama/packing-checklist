# Member 2: Data

**MUHAMMAD QHUDZAIREE BIN ZAINOL ABIDIN (2311963)**

You own the data side of the app: the model, the sample items, saving to the
phone, the custom `TripChip` widget, and the About screen. On Monday you put
the README together.

| Your files | Grading sheet items |
|---|---|
| `lib/models/pack_item.dart` | Core 2: model with 5+ fields |
| `lib/data/sample_items.dart` | Milestone 1 dummy data |
| `lib/services/storage.dart` | Core 4: survives a full restart |
| `lib/widgets/trip_chip.dart` | Core 7: custom widget used in 2 places |
| `lib/screens/about_screen.dart` | Core 1: About screen |
| `README.md` | README (2 marks) |

Read `docs/PLAN.md` first for the git steps.

---

## Task 1: Friday 11 Dec, morning (Milestone 1)

**You go first.** Everyone else uses your model and sample data, so try to
have this merged by **Friday 12 noon**.

```
git checkout main
git pull
git checkout -b m2-task1
```

### Step 1.1: Finish the model

Replace everything in `lib/models/pack_item.dart` with:

```dart
// OWNER: Member 2 (Data).
// Core spec 2: one model class with 5+ fields (Week 4).
class PackItem {
  String item;
  String trip;
  int qty;
  bool packed; // not final, so the tick can flip it: i.packed = !i.packed
  bool essential;

  PackItem({
    required this.item,
    required this.trip,
    this.qty = 1,
    this.packed = false,
    this.essential = false,
  });

  // Week 8: object -> map, so it can be turned into JSON text and saved.
  Map<String, dynamic> toJson() => {
    'item': item,
    'trip': trip,
    'qty': qty,
    'packed': packed,
    'essential': essential,
  };

  // Week 8: map -> object, when reading the saved JSON back.
  factory PackItem.fromJson(Map<String, dynamic> json) => PackItem(
    item: json['item'] as String,
    trip: json['trip'] as String,
    qty: json['qty'] as int,
    packed: json['packed'] as bool,
    essential: json['essential'] as bool,
  );

  // Used by the edit form: copy the edited values into this same object.
  void updateFrom(PackItem other) {
    item = other.item;
    trip = other.trip;
    qty = other.qty;
    packed = other.packed;
    essential = other.essential;
  }
}
```

**What to understand:**
- The fields are **not `final`**. The topic sheet's tick is
  `i.packed = !i.packed`, which changes the object directly. Campus Buddy's
  `Course` used `final` + `copyWith` instead; be ready to say why we didn't.
- `toJson` and `fromJson` are the same idea as `PrayerTimes.fromJson` in the
  Week 8 handout. `shared_preferences` can only store simple things like
  strings, so we turn each object into a map, and the whole list into JSON text.
- `factory` means "a constructor that builds the object from something else".
- `updateFrom` is used by Member 4: after editing, the detail screen copies
  the new values into the **same** object that is in the list.

Commit: `git add .` then `git commit -m "Add toJson, fromJson and updateFrom to PackItem"`

### Step 1.2: The five sample items

Replace everything in `lib/data/sample_items.dart` with:

```dart
import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 2 (Data).
// The five items from the topic sheet (Milestone 1 dummy data).
// Loaded only the very first time, when nothing has been saved yet.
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
```

**Why a function and not a `const` list** (Campus Buddy used `const`):
our items can change (`packed` flips), so they can't be `const`. A function
gives a fresh list every time it's called.

Commit: `git commit -am "Add the five sample items from the topic sheet"`

**Push now and open a PR**, so the others can start:

```
git push -u origin m2-task1
```

Then on GitHub: **Compare & pull request** → **Create pull request**.
Tell the group chat it's ready. M3 reviews it.

### Step 1.3: About screen

Start a new branch after your PR is merged:

```
git checkout main
git pull
git checkout -b m2-about
```

Replace everything in `lib/screens/about_screen.dart` with:

```dart
import 'package:flutter/material.dart';

// OWNER: Member 2 (Data).
// Core spec 1: About screen that credits the group.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // A list of records: (name, matric). Week 4 style list of data.
  static const _members = [
    ('MUHAMMAD ZULNAZMI RAFIQI BIN AZHARY', '2311687'),
    ('MUHAMMAD QHUDZAIREE BIN ZAINOL ABIDIN', '2311963'),
    ("'ALI KARAMI BIN MAT SUKRI", '2312983'),
    ('MUHAMMAD IQBAL BIN ZULFIKRI', '2317077'),
  ];

  // First real letter of the name, so "'ALI" shows "A" in the avatar.
  static String _initial(String name) =>
      RegExp(r'[A-Za-z]').firstMatch(name)?.group(0) ?? '?';

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Icon(Icons.luggage, size: 72, color: scheme.primary),
          const SizedBox(height: 12),
          Text(
            'Packing Checklist',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          const Text(
            'Never leave your laptop charger at the hostel again.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Text('Group members', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: _members
                  .map(
                    (m) => ListTile(
                      leading: CircleAvatar(child: Text(_initial(m.$1))),
                      title: Text(m.$1),
                      subtitle: Text('Matric no. ${m.$2}'),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'CSCI 4311 Mobile Application Development\n'
            'Group Project, Topic 24\n'
            'Version 1.0.0',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
```

**What to understand:**
- `('NAME', '2311687')` is a **record**: two values in one. `m.$1` is the
  first value (name), `m.$2` the second (matric).
- `"'ALI ..."` uses double quotes because the name contains a `'`.
- `.map(...).toList()` turns each member into a `ListTile`, the same
  pattern as building a list of widgets in the labs.

**Check it:** the About tab appears once Member 4 adds the bottom nav. Until
then, you can test it by temporarily changing `home:` in `main.dart` to
`const AboutScreen()`. **Change it back before you commit.**

Commit, push, open a PR.

---

## Task 2: Saturday 12 – Sunday 13 Dec (Milestone 2)

```
git checkout main
git pull
git checkout -b m2-task2
```

### Step 2.1: Save to the phone (core item 4)

Replace everything in `lib/services/storage.dart` with:

```dart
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
```

**What to understand** (you **will** be asked "where is an item saved?"):
- `shared_preferences` is a small key–value store on the phone. It keeps
  data after the app is closed. (Mini-guide: Section 12 of the brief.)
- **save:** list of objects → `toJson()` each → list of maps →
  `jsonEncode` → one string → `setString('pack_items', ...)`.
- **load:** `getString('pack_items')` → `jsonDecode` → list of maps →
  `PackItem.fromJson` each → list of objects.
- If nothing was saved yet (`text == null`, the very first launch), it
  returns the sample items.
- `async` / `await`: reading storage takes a moment, so these return a
  `Future`, like the HTTP call in Week 8.
- Member 1 already calls `Storage.load()` and `Storage.save()`. Before your
  change they did nothing; now they really save. Nobody else has to change.

**Check it (this is what the marker checks):**
1. `flutter run`, tick an item, add one if Member 3's form is ready.
2. Stop the app **fully**: press `q` in the terminal, or swipe it away on
   the phone. **Hot reload does not count.**
3. `flutter run` again. Your changes are still there.

Commit: `git commit -am "Save and load items with shared_preferences"`

### Step 2.2: The custom TripChip widget (core item 7)

Replace everything in `lib/widgets/trip_chip.dart` with:

```dart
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
```

**What to understand:**
- It's a **widget, not a screen**: no `Scaffold`. That's what core item 7 asks.
- It takes numbers in and shows them. It does not count anything itself.
- `selected` changes the colour (the chip Member 1's user tapped).
- `allPacked` is a **getter**: a value worked out each time it's read.
- `if (showBar) ...[ ]` adds the progress bar only on the detail screen.
- `total == 0 ? 0 : packed / total` avoids dividing by zero.

**Check it:** run the app. The chips row (Member 1) and the detail screen
(Member 4) now use your design. Commit, push, open a PR.

---

## Task 3: Monday 14 Dec (README + recording)

You have no extension (4 members need only 3). Instead you own the README,
which is worth 2 marks, and the recording.

### Step 3.1: README

`README.md` already has the headings. On a new branch (`m2-readme`):

1. Ask each member for **one line** on what they built, for the
   contribution table (1 mark). Use the "Who does what" table in `PLAN.md`
   as a starting point.
2. Tick each line in the features checklist **only after you've seen it
   work** on the emulator.
3. Check the "How to run" commands work on a fresh clone.

### Step 3.2: The 2-minute recording (Tuesday)

Record the emulator screen (Windows: `Win + Alt + R` with Xbox Game Bar, or
the emulator's own screen record button under "…" → Record and Playback).
Follow the demo order in `PLAN.md`. If the live demo fails on the day, the
marks move to this recording, so make it a good one.

---

## Know your code (viva)

Be ready to open the file and point at the line:

- "Where is an item saved?" → `Storage.save()` in `services/storage.dart`
- "Where does the model convert to/from JSON?" → `toJson()` / `fromJson()` in `models/pack_item.dart`
- "Which widget is reused, and where?" → `TripChip`, used in `checklist_screen.dart` and `item_detail_screen.dart`
- "Why does the data survive a restart but not a hot reload test?" → hot
  reload keeps the app in memory; only a full stop proves it was saved.
