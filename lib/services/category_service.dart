import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/api_service.dart';
import '../common/utils/app_config.dart';

class CategoryService extends ApiService {
  Future<List<Market>> retrieveMarket() async {
    try {
      print("CategoryService: Fetching markets from ${AppConfig.shared.apiHttp}/market");
      final result = await dio.get("${AppConfig.shared.apiHttp}/market");
      print("CategoryService: Received ${result.data}");

      final markets = (result.data as Iterable).map((e) => Market.fromJson(e)).toList();
      print("CategoryService: Parsed ${markets.length} markets");
      return markets;
    } catch (e) {
      print("CategoryService: Error fetching markets - $e");
      rethrow;
    }
  }
}
