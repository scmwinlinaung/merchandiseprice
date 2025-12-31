import 'package:myanmarmarketprice/common/utils/app_config.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/item_price.dart';
import 'package:myanmarmarketprice/models/location.dart';
import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/api_service.dart';

class AdminService extends ApiService {
  Future<void> createItemPrice(ItemPrice itemPrice) async {
    final response = await dio.post("${AppConfig.shared.apiHttp}/itemPrice",
        data: itemPrice.toJson());
    print("response ==== ${response.data}");
    if (response.statusCode == 200) {
    } else {}
  }

  Future<void> createItem(Item item) async {
    final response =
        await dio.post("${AppConfig.shared.apiHttp}/item", data: item.toJson());
    if (response.statusCode == 200) {
    } else {}
  }

  Future<List<Market>> retrieveMarkets() async {
    final result = await dio.get("${AppConfig.shared.apiHttp}/market");

    return (result.data as Iterable).map((e) => Market.fromJson(e)).toList();
  }

  Future<List<Item>> retrieveItems(String marketId, String locationId) async {
    print("marketId = $marketId");
    print("locationId = $locationId");
    final result = await dio.get("${AppConfig.shared.apiHttp}/itemByMarketId",
        data: {"marketId": marketId, "locationId": locationId});
    print("result ==== ${result.data as Iterable}");
    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }

  Future<List<Location>> retrieveLocation() async {
    final result = await dio.get("${AppConfig.shared.apiHttp}/location");

    return (result.data as Iterable).map((e) => Location.fromJson(e)).toList();
  }

  Future<List<Item>> retrieveItem(String marketId, String locationId) async {
    final result = await dio.get(
        "${AppConfig.shared.apiHttp}/allItemWithLatestPrice",
        queryParameters: {"marketId": marketId, "locationId": locationId});

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }
}
