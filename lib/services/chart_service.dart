import 'package:myanmarmarketprice/services/api_service.dart';
import '../common/utils/app_config.dart';

class ChartService extends ApiService {
  Future<List<String>> retrieveItemName() async {
    final result = await dio.get("${AppConfig.shared.apiHttp}/itemName");
    return (result.data as Iterable).map((e) => e["name"].toString()).toList();
  }
}
