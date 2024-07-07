import 'package:dio/dio.dart';
import 'package:myanmarmarketprice/models/market.dart';
import '../common/utils/app_config.dart';

class CategoryService {
  final dio = Dio();

  Future<List<Market>> retrieveMarket() async {
    final result = await dio.get("${AppConfig.shared.apiHttp}/market");

    return (result.data as Iterable).map((e) => Market.fromJson(e)).toList();
  }
}
