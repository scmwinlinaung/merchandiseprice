import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/api_service.dart';
import '../common/utils/app_config.dart';

class ChartService extends ApiService {
  Future<List<String>> retrieveItemName(String marketId) async {
    final result =
        await dio.get("${AppConfig.shared.apiHttp}/itemName/$marketId");
    return (result.data as Iterable).map((e) => e["name"].toString()).toList();
  }

  Future<List<Market>> retrieveMarket() async {
    final result = await dio.get("${AppConfig.shared.apiHttp}/market");
    return (result.data as Iterable).map((e) => Market.fromJson(e)).toList();
  }
}
