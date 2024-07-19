import 'package:dio/dio.dart';
import 'package:myanmarmarketprice/models/item.dart';

import '../common/utils/app_config.dart';

class CurrencyService {
  final dio = Dio();

  Future<List<Item>> retrieveCurrency(String marketId) async {
    final result = await dio
        .get("${AppConfig.shared.apiHttp}/allItemWithLatestPrice/$marketId");

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }
}
