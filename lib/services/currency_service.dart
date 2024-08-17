import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/api_service.dart';

import '../common/utils/app_config.dart';

class CurrencyService extends ApiService {
  Future<List<Item>> retrieveCurrency(String marketId) async {
    final result = await dio
        .get("${AppConfig.shared.apiHttp}/allItemWithLatestPrice/$marketId");

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }

  Future<List<Item>> summaryOfAItemPrice(String itemId, String locationId,
      String startDate, String endDate) async {
    final result = await dio.get(
        "${AppConfig.shared.apiHttp}/summaryOfAItemPrice",
        data: {itemId, locationId, startDate, endDate});

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }
}
