# Member 3: Form

**'ALI KARAMI BIN MAT SUKRI (2312983)**, also the repo owner.

You own the add/edit form and its validation. On Monday you add extension
**E2 Sort menu**. You also set up the GitHub repo today.

| Your files | Grading sheet items |
|---|---|
| `lib/screens/item_form_screen.dart` | Core 1 (form screen), Core 3 (create + update), Core 6 (validation) |
| `lib/utils/sort_items.dart` (new, Monday) | Extension E2 |
| `lib/widgets/sort_menu_button.dart` (new, Monday) | Extension E2 |

Read `docs/PLAN.md` first for the git steps.

**The agreed contract for your screen** (others already call it this way,
so don't change it):
- `ItemFormScreen(trips: [...])` → **add** mode (Member 1 calls this)
- `ItemFormScreen(item: x, trips: [...])` → **edit** mode, fields filled in from `x` (Member 4 calls this)
- When saved, it pops a **new** `PackItem` with the values. When the user
  presses back, it pops nothing (`null`).

---

## Task 0: Thursday 10 Dec (today): set up the repo

### Step 0.1: Tell git who you are (once on this laptop)

Use the email of your GitHub account:

```
git config --global user.name "Ali Karami"
git config --global user.email "your-github-email@example.com"
```

### Step 0.2: Make the first commit

In a terminal inside the `packing_checklist_team` folder:

```
git init -b main
git add .
git commit -m "Starter project: stubs for every screen, team plan and task sheets"
```

### Step 0.3: Create the repo on GitHub

1. github.com → **+** (top right) → **New repository**
2. Name: `packing-checklist` (or your group name). **Private.**
3. **Don't** tick "Add a README" or ".gitignore" (we already have them).
4. Click **Create repository**, then copy the two lines GitHub shows under
   "…or push an existing repository", which look like:
   ```
   git remote add origin https://github.com/<your-username>/packing-checklist.git
   git push -u origin main
   ```
   Run them.

### Step 0.4: Invite the other three

Repo → **Settings** → **Collaborators** → **Add people** → their GitHub
usernames. They get an email and must click **Accept**.

Post the repo link in the group chat with: "Accept the invite, clone, run
it, then read `docs/PLAN.md` and your sheet in `docs/tasks/`."

**Why private:** the grading sheet flags "code similar to another group".
For submission, either zip it or add the lecturer as a collaborator.

---

## Task 1: Friday 11 Dec (Milestone 1)

```
git checkout main
git pull
git checkout -b m3-task1
```

### Step 1.1: The form, without validation yet

Replace everything in `lib/screens/item_form_screen.dart` with:

```dart
import 'package:flutter/material.dart';
import 'package:packing_checklist/models/pack_item.dart';

// OWNER: Member 3 (Form).
// Core spec 3 (Create + Update) and 6 (form validation).
// One form for both jobs: pass an item to edit it, or nothing to add.
// It pops a new PackItem with the values, or null if the user backs out.
class ItemFormScreen extends StatefulWidget {
  const ItemFormScreen({super.key, this.item, this.trips = const []});

  final PackItem? item; // null = add mode
  final List<String> trips; // existing trips, offered as quick picks

  @override
  State<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends State<ItemFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _itemCtrl;
  late final TextEditingController _tripCtrl;
  late final TextEditingController _qtyCtrl;
  late bool _essential;
  late bool _packed;

  bool get _isEdit => widget.item != null;

  @override
  void initState() {
    super.initState();
    final i = widget.item;
    _itemCtrl = TextEditingController(text: i?.item ?? '');
    _tripCtrl = TextEditingController(text: i?.trip ?? '');
    _qtyCtrl = TextEditingController(text: '${i?.qty ?? 1}');
    _essential = i?.essential ?? false;
    _packed = i?.packed ?? false;
  }

  @override
  void dispose() {
    _itemCtrl.dispose();
    _tripCtrl.dispose();
    _qtyCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final result = PackItem(
      item: _itemCtrl.text.trim(),
      trip: _tripCtrl.text.trim(),
      qty: int.tryParse(_qtyCtrl.text.trim()) ?? 1,
      packed: _packed,
      essential: _essential,
    );
    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit item' : 'Add item')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _itemCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Item',
                hintText: 'e.g. Laptop charger',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _tripCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Trip',
                hintText: 'e.g. Balik kampung, Dec',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _qtyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Quantity',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              title: const Text('Essential'),
              subtitle: const Text("Can't leave without it"),
              value: _essential,
              onChanged: (v) => setState(() => _essential = v),
            ),
            SwitchListTile(
              title: const Text('Already packed'),
              value: _packed,
              onChanged: (v) => setState(() => _packed = v),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              icon: Icon(_isEdit ? Icons.save : Icons.add),
              label: Text(_isEdit ? 'Save changes' : 'Add item'),
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
```

**What to understand:**
- It's the same shape as `AddCourseDialog` from the labs (`Form`,
  `GlobalKey<FormState>`, controllers, `_submit`), but a full screen,
  because it also has to **edit** and has five fields.
- `late final`: the controllers are created in `initState`, not on the
  line where they're declared, because they need `widget.item`.
- **Add vs edit:** in `initState`, `widget.item` is `null` in add mode, so
  `i?.item ?? ''` gives an empty box. In edit mode it fills in the old value.
- `dispose()` frees the controllers when the screen closes (as in the labs).
- `_submit` builds a **new** `PackItem` and pops it. In edit mode, Member 4
  copies those values into the real item with `updateFrom`.
- `int.tryParse(...) ?? 1`: `tryParse` gives `null` instead of crashing on
  text like "abc". In Task 2, validation stops bad numbers before this line.

**Check it:** run the app → **Add item** → fill it in → **Add item**. The new
item appears in Member 1's list. Press back instead: nothing is added.

Commit, push, open a PR. Member 4 reviews it.

---

## Task 2: Saturday 12 – Sunday 13 Dec (Milestone 2)

```
git checkout main
git pull
git checkout -b m3-task2
```

### Step 2.1: Validation, three rules (core item 6)

Add a `validator:` to each text field, right after its `decoration: ...`.

**Item** field, after its `decoration`:

```dart
              // Rule 1: item not empty.
              validator: (v) =>
                  (v?.trim().isEmpty ?? true) ? 'Item name is required' : null,
```

**Trip** field, after its `decoration`:

```dart
              // Rule 2: every item must belong to a trip.
              validator: (v) =>
                  (v?.trim().isEmpty ?? true) ? 'Trip is required' : null,
```

**Quantity** field, after its `decoration`:

```dart
              // Rule 3: qty is a whole number, 1 to 99 (int.tryParse + range).
              validator: (v) {
                final n = int.tryParse(v?.trim() ?? '');
                if (n == null) return 'Enter a whole number';
                if (n < 1) return 'Quantity must be at least 1';
                if (n > 99) return 'Quantity must be 99 or less';
                return null;
              },
```

**What to understand** (you will be asked "where does validation happen?"):
- A validator returns a **message** when the value is wrong, or `null`
  when it's fine.
- `_formKey.currentState!.validate()` in `_submit` runs **all** the
  validators. If any returns a message, it's shown under the field and
  `_submit` stops (`return`), so nothing is popped.
- `v?.trim().isEmpty ?? true`: `trim()` removes spaces, so "   " counts as
  empty. If `v` is `null`, treat it as empty.
- Rule 3 is the one the topic sheet asks for: "qty an int ≥ 1
  (`int.tryParse` + range)". We added an upper limit of 99 too.

### Step 2.2: Quick-pick buttons for existing trips

Between the **Trip** field and the `SizedBox(height: 16)` before the
**Quantity** field, add:

```dart
            if (widget.trips.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: widget.trips
                    .map(
                      (t) => ActionChip(
                        label: Text(t),
                        onPressed: () => setState(() => _tripCtrl.text = t),
                      ),
                    )
                    .toList(),
              ),
            ],
```

**Why:** the trip name must match exactly ("Futsal tournament"), or the
item lands in a new trip by mistake. Tapping a chip fills it in for you.
`Wrap` moves chips to the next line when there's no room.

**Check it:**
1. Add item → press **Add item** with everything empty: "Item name is
   required" and "Trip is required" appear.
2. Quantity `0` → "Quantity must be at least 1". `abc` → "Enter a whole number".
3. Tap a trip chip: the Trip box fills in.

Commit, push, open a PR.

---

## Task 3: Monday 14 Dec (Extension E2 Sort menu)

**Wait until Member 1's E3 is merged** (about Monday 11 am). You edit
their file too, and pulling first avoids conflicts.

```
git checkout main
git pull
git checkout -b m3-e2-sort
```

### Step 3.1: Create `lib/utils/sort_items.dart` (the logic)

```dart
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
```

### Step 3.2: Create `lib/widgets/sort_menu_button.dart` (the button)

```dart
import 'package:flutter/material.dart';
import 'package:packing_checklist/utils/sort_items.dart';

// OWNER: Member 3. Extension E2: Sort menu (the button in the app bar).
class SortMenuButton extends StatelessWidget {
  const SortMenuButton({
    super.key,
    required this.value,
    required this.onSelected,
  });

  final SortBy value; // the sort that is on now (shown as selected)
  final ValueChanged<SortBy> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<SortBy>(
      icon: const Icon(Icons.sort),
      tooltip: 'Sort',
      initialValue: value,
      onSelected: onSelected,
      itemBuilder: (_) => const [
        PopupMenuItem(value: SortBy.added, child: Text('Order added')),
        PopupMenuItem(value: SortBy.name, child: Text('Name A–Z')),
        PopupMenuItem(
          value: SortBy.unpackedFirst,
          child: Text('Unpacked first'),
        ),
        PopupMenuItem(
          value: SortBy.essentialFirst,
          child: Text('Essentials first'),
        ),
      ],
    );
  }
}
```

### Step 3.3: Connect it to the list screen (Member 1's file)

In `lib/screens/checklist_screen.dart`, make **only** these four changes:

1. Add two imports at the top:
   ```dart
   import 'package:packing_checklist/utils/sort_items.dart';
   import 'package:packing_checklist/widgets/sort_menu_button.dart';
   ```
2. Under `String? _selectedTrip; ...` add:
   ```dart
     SortBy _sortBy = SortBy.added; // E2 (Member 3)
   ```
3. Replace `appBar: AppBar(title: const Text('Packing Checklist')),` with:
   ```dart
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
   ```
4. Replace `children: _groupedTiles(visible),` with:
   ```dart
                       children: _groupedTiles(sortItems(visible, _sortBy)),
   ```

**What to understand:**
- An `enum` is a fixed set of named choices, here the four sort options.
- `sort` needs a compare function: negative means "a first", positive
  means "b first", 0 means "same".
  `(a.packed ? 1 : 0) - (b.packed ? 1 : 0)` puts unpacked (0) before packed (1).
- When two items compare as equal, the function falls back to their
  original order, so the list doesn't shuffle.
- It sorts a **copy**, so the saved order never changes. "Order added"
  always gets the original order back.
- Trips stay in place; only the items **inside** each trip move. That's
  because Member 1's `_groupedTiles` loops over the trips first.

**Check it:** sort icon (top right) → **Unpacked first**: in "Balik kampung",
Telekung (packed) moves below Ringgit cash. **Name A–Z**, **Essentials
first**, then **Order added** brings back the original order.

Commit, push, open a PR, and **tell Member 4 when it's merged**.

---

## Know your code (viva)

- "Where does validation happen?" → the `validator:` on each field, run by `_formKey.currentState!.validate()` in `_submit()`
- "How does the same form do add and edit?" → `widget.item` is `null` for add; `initState` fills the boxes from it for edit
- "How does the new item get back to the list?" → `Navigator.pop(context, result)`; Member 1's `_addItem` is waiting with `await`
- "How does sorting work without changing saved data?" → `sortItems` sorts a copy, and `build` uses it only for display
