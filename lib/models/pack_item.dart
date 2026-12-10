// OWNER: Member 2 (Data). See docs/tasks/m2-data.md
//
// The five fields are agreed by the whole group (topic sheet, section 2),
// so everyone can use PackItem from day one. Member 2 adds toJson,
// fromJson and updateFrom.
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
