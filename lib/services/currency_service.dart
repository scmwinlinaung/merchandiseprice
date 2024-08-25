import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/summary_of_item.dart';
import 'package:myanmarmarketprice/services/api_service.dart';

import '../common/utils/app_config.dart';

class CurrencyService extends ApiService {
  Future<List<Item>> retrieveCurrency(String marketId) async {
    final result = await dio
        .get("${AppConfig.shared.apiHttp}/allItemWithLatestPrice/$marketId");

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }

  Future<List<SummaryOfItem>> summaryOfAItemPrice(String itemId,
      String locationId, String startDate, String endDate) async {
    print(itemId);
    print(locationId);
    print(startDate);
    print(endDate);
    final result = await dio.get(
        "${AppConfig.shared.apiHttp}/summaryOfAItemPrice",
        queryParameters: {
          "itemId": itemId,
          "locationId": locationId,
          "startDate": startDate,
          "endDate": endDate
        });
    print(result.data);
    return (result.data as Iterable)
        .map((e) => SummaryOfItem.fromJson(e))
        .toList();
  }
}
