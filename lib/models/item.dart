import 'package:myanmarmarketprice/common/utils/date_formation.dart';

enum Status { UP, DOWN }

class Item {
  final String id;
  final String name;
  final String marketId;
  final String unit;
  final double buyPrice;
  final double sellPrice;
  final double buyPriceChanges;
  final double sellPriceChanges;
  final Status status;
  final DateTime createdDatetime;
  final DateTime modifiedDatetime;

  Item(
      {required this.id,
      required this.name,
      required this.marketId,
      required this.unit,
      required this.buyPrice,
      required this.sellPrice,
      required this.buyPriceChanges,
      required this.sellPriceChanges,
      required this.status,
      required this.createdDatetime,
      required this.modifiedDatetime});
  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
        id: json["id"] ?? "",
        name: json["name"] ?? "",
        marketId: json["market_id"] ?? "",
        unit: json["unit"] ?? "",
        buyPrice: double.parse((json["buyPrice"] ?? 0).toString()),
        sellPrice: double.parse((json["sellPrice"] ?? 0).toString()),
        buyPriceChanges:
            double.parse((json["buyPriceChanges"] ?? 0).toString()),
        sellPriceChanges:
            double.parse((json["sellPriceChanges"] ?? 0).toString()),
        status: Status.values.byName(json["status"] ?? ""),
        createdDatetime: DateFormation()
            .convertStringToYYYYMMDDHHMMSS(json["createdDatetime"] ?? ""),
        modifiedDatetime: DateFormation()
            .convertStringToYYYYMMDDHHMMSS(json["modifiedDatetime"] ?? ""));
  }
}
