import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/api_service.dart';
import '../common/utils/app_config.dart';

class CategoryService extends ApiService {
  Future<List<Market>> retrieveMarket() async {
    final result = await dio.get("${AppConfig.shared.apiHttp}/market");

    return (result.data as Iterable).map((e) => Market.fromJson(e)).toList();
  }
}
