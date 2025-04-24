import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/models/base_model.dart';

enum Status { UP, DOWN, UNCHANGE }

class Item extends BaseModel {
  final String name;
  final String marketId;
  final String locationId;
  final String unit;
  final double buyPrice;
  final double sellPrice;
  final double buyPriceChanges;
  final double sellPriceChanges;
  final Status status;
  final String marketName;
  final DateTime time;

  Item(
      {required super.id,
      required super.createdDatetime,
      required super.modifiedDatetime,
      required this.name,
      required this.marketId,
      required this.locationId,
      required this.unit,
      required this.buyPrice,
      required this.sellPrice,
      required this.buyPriceChanges,
      required this.sellPriceChanges,
      required this.status,
	  required this.marketName,
      required this.time});

factory Item.MMK() {
  return Item(
    id: 'mmk-id',
    name: 'MMK',
    marketId: '',
    locationId: '',
    unit: 'MMK',
    buyPrice: 1,
    sellPrice: 1, // ✅ Fix here
    buyPriceChanges: 0,
    sellPriceChanges: 0,
    status: Status.DOWN,
    time: DateTime.now(),
	marketName: 'Currency',
    createdDatetime: DateTime.now(),
    modifiedDatetime: DateTime.now(),
  );
}

  factory Item.empty() {
    return Item(
        id: '',
        createdDatetime: DateTime.now(),
        modifiedDatetime: DateTime.now(),
        name: '',
        marketId: '',
        locationId: '',
        unit: '',
        buyPrice: 0,
        sellPrice: 0,
        buyPriceChanges: 0,
        sellPriceChanges: 0,
        status: Status.DOWN,
		marketName: '',
        time: DateTime.now());
  }

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
        id: json["id"] ?? "",
        locationId: json["locationId"] ?? "",
        name: json["name"] ?? "",
        marketId: json["marketId"] ?? "",
        unit: json["unit"] ?? "",
		    marketName: json["marketName"] ?? "",
        buyPrice: double.parse((json["buyPrice"] ?? 0).toString()),
        sellPrice: double.parse((json["sellPrice"] ?? 0).toString()),
        buyPriceChanges:
            double.parse((json["buyPriceChanges"] ?? 0).toString()),
        sellPriceChanges:
            double.parse((json["sellPriceChanges"] ?? 0).toString()),
        status: Status.values.byName(json["status"] ?? "UNCHANGE"),
        time: DateFormation().convertStringToYYYYMMDDHHMMSS(json["time"] ?? ""),
        createdDatetime: DateFormation()
            .convertStringToYYYYMMDDHHMMSS(json["createdDatetime"] ?? ""),
        modifiedDatetime: DateFormation()
            .convertStringToYYYYMMDDHHMMSS(json["modifiedDatetime"] ?? ""));
  }
    Map<String, dynamic> toJson() {
    return {
      "name": name,
      "marketId": marketId,
      "unit": unit,
    
  };
}
}
