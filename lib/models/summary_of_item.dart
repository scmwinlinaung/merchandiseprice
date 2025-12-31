import 'package:myanmarmarketprice/models/item.dart';

import '../common/utils/date_formation.dart';

class SummaryOfItem {
  final String name;
  final String unit;
  final DateTime date;
  final List<Item> priceHistory;

  SummaryOfItem(
      {required this.name,
      required this.unit,
      required this.date,
      required this.priceHistory});
  factory SummaryOfItem.fromJson(Map<String, dynamic> json) {
    return SummaryOfItem(
        name: json["name"] ?? "",
        unit: json["unit"] ?? "",
        date: DateFormation().convertStringToYYYYMMDDHHMMSS(json["date"] ?? ""),
        priceHistory: List.from(json["priceHistory"] ?? [])
            .map((e) => Item.fromJson(e))
            .toList());
  }
}
