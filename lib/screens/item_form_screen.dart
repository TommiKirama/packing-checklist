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
              // Rule 1: item not empty.
              validator: (v) =>
                  (v?.trim().isEmpty ?? true) ? 'Item name is required' : null,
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
              // Rule 2: every item must belong to a trip.
              validator: (v) =>
                  (v?.trim().isEmpty ?? true) ? 'Trip is required' : null,
            ),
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
            const SizedBox(height: 16),
            TextFormField(
              controller: _qtyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Quantity',
                border: OutlineInputBorder(),
              ),
              // Rule 3: qty is a whole number, 1 to 99 (int.tryParse + range).
              validator: (v) {
                final n = int.tryParse(v?.trim() ?? '');
                if (n == null) return 'Enter a whole number';
                if (n < 1) return 'Quantity must be at least 1';
                if (n > 99) return 'Quantity must be 99 or less';
                return null;
              },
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
