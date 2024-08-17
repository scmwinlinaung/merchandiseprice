import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/api_service.dart';

import '../common/utils/app_config.dart';

class CurrencyService extends ApiService {
  Future<List<Item>> retrieveCurrency(String marketId) async {
    final result = await dio
        .get("${AppConfig.shared.apiHttp}/allItemWithLatestPrice/$marketId");

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }

  Future<List<Item>> getPriceHistoryOfCurrrency(String itemId) async {
    final result =
        await dio.get("${AppConfig.shared.apiHttp}/itemPriceHistory/$itemId");

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }
}
