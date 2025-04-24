import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/location.dart';
import 'package:myanmarmarketprice/models/summary_of_item.dart';
import 'package:myanmarmarketprice/services/api_service.dart';
import '../common/utils/app_config.dart';

class PetrolAndDisealService extends ApiService {
  Future<List<Item>> retrievePetrolAndDiseal(String marketId, String locationId) async {
    final result = await dio
        .get("${AppConfig.shared.apiHttp}/allItemWithLatestPrice",
            queryParameters: {"marketId": marketId,
            "locationId": locationId
            });

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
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

  Future<List<Location>> retrieveLocation() async {
    final result = await dio.get(
        "${AppConfig.shared.apiHttp}/location");

    return (result.data as Iterable)
        .map((e) => Location.fromJson(e))
        .toList();
  }
}
