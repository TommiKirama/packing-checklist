// OWNER: Member 2 (Data). See docs/tasks/m2-data.md
//
// The five fields are agreed by the whole group (topic sheet, section 2),
// so everyone can use PackItem from day one. Member 2 adds toJson,
// fromJson and updateFrom.
class PackItem {
  String item;
  String trip;
  int qty;
  bool packed;
  bool essential;

  PackItem({
    required this.item,
    required this.trip,
    this.qty = 1,
    this.packed = false,
    this.essential = false,
  });
}
