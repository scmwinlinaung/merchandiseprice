import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/api_service.dart';
import '../common/utils/app_config.dart';
import '../models/item.dart';
import '../models/summary_of_item.dart';

class ChartService extends ApiService {
  Future<List<Item>> retrieveItems() async {
    final result = await dio
        .get("${AppConfig.shared.apiHttp}/items");

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }
  //Future<List<Item>> retrieveItem(String marketId) async {
  //  final result = await dio
  //      .get("${AppConfig.shared.apiHttp}/allItemWithLatestPrice/$marketId");

  //  return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  //}

  Future<List<Market>> retrieveMarket() async {
    final result = await dio.get("${AppConfig.shared.apiHttp}/market");
    return (result.data as Iterable).map((e) => Market.fromJson(e)).toList();
  }

  Future<List<SummaryOfItem>> summaryOfAItemPrice(String itemId,
      String locationId, String startDate, String endDate) async {
    final result = await dio.get(
        "${AppConfig.shared.apiHttp}/summaryOfAItemPrice",
        queryParameters: {
          "itemId": itemId,
          "locationId": locationId,
          "startDate": startDate,
          "endDate": endDate
        });
    return (result.data as Iterable)
        .map((e) => SummaryOfItem.fromJson(e))
        .toList();
  }
}
