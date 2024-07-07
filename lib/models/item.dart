enum Status { UP, DOWN }

class Item {
  final String id;
  final String name;
  final String marketId;
  final String locationId;
  final double buyPrice;
  final double sellPrice;
  final double buyPriceChanges;
  final double sellPriceChanges;
  final String unit;
  final Status status;
  final String createdDatetime;
  final String modifiedDatetime;

  Item(
      {required this.id,
      required this.name,
      required this.marketId,
      required this.locationId,
      required this.buyPrice,
      required this.sellPrice,
      required this.buyPriceChanges,
      required this.sellPriceChanges,
      required this.unit,
      required this.status,
      required this.createdDatetime,
      required this.modifiedDatetime});
  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
        id: json["id"] ?? "",
        name: json["name"] ?? "",
        marketId: json["market_id"] ?? "",
        locationId: json["location_id"] ?? "",
        buyPrice: double.tryParse(json["buy_price"].toString()) ?? 0.0,
        sellPrice: double.tryParse(json["sell_price"].toString()) ?? 0.0,
        buyPriceChanges:
            double.tryParse(json["buy_price_changes"].toString()) ?? 0.0,
        sellPriceChanges:
            double.tryParse(json["buy_price_changes"].toString()) ?? 0.0,
        unit: json["unit"] ?? "",
        status: Status.values.byName(json["status"] ?? ""),
        createdDatetime: json["created_datetime"] ?? "",
        modifiedDatetime: json["modified_datetime"] ?? "");
  }
}
