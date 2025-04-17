import 'package:myanmarmarketprice/models/base_model.dart';

class ItemPrice extends BaseModel{
  final String locationId;
  final String itemId;
  final double buyPrice;
  final double sellPrice;
  final double buyPriceChanges;
  final double sellPriceChanges;
  final String status; // "UP", "DOWN", "SAME"

  ItemPrice({
    required this.locationId,
    required this.itemId,
    required this.buyPrice,
    required this.sellPrice,
    required this.buyPriceChanges,
    required this.sellPriceChanges,
    required this.status, 
    required super.id,
    required super.createdDatetime,
    required super.modifiedDatetime,
  });

  factory ItemPrice.fromJson(Map<String, dynamic> json) {
    return ItemPrice(
      id: json['id'], 
      locationId: json['locationId'],
      itemId: json['itemId'],
      buyPrice: (json['buyPrice'] as num).toDouble(),
      sellPrice: (json['sellPrice'] as num).toDouble(),
      buyPriceChanges: (json['buyPriceChanges'] as num).toDouble(),
      sellPriceChanges: (json['sellPriceChanges'] as num).toDouble(),
      status: json['status'], 
      createdDatetime: json['createdDatetime'], 
      modifiedDatetime: json['modifiedDatetime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'locationId': locationId,
      'itemId': itemId,
      'buyPrice': buyPrice,
      'sellPrice': sellPrice,
      'buyPriceChanges': buyPriceChanges,
      'sellPriceChanges': sellPriceChanges,
      'status': status,
      'createdDatetime': createdDatetime.toIso8601String(),
      'modifiedDatetime': modifiedDatetime.toIso8601String(),
    };
  }
}
