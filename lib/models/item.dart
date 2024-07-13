enum Status { UP, DOWN }

class Item {
  final String id;
  final String name;
  final String marketId;
  final String unit;
  final Status status;
  final String createdDatetime;
  final String modifiedDatetime;

  Item(
      {required this.id,
      required this.name,
      required this.marketId,
      required this.unit,
      required this.status,
      required this.createdDatetime,
      required this.modifiedDatetime});
  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
        id: json["id"] ?? "",
        name: json["name"] ?? "",
        marketId: json["market_id"] ?? "",
        unit: json["unit"] ?? "",
        status: Status.values.byName(json["status"] ?? ""),
        createdDatetime: json["created_datetime"] ?? "",
        modifiedDatetime: json["modified_datetime"] ?? "");
  }
}
