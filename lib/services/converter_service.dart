import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/api_service.dart';
import '../common/utils/app_config.dart';

class ConverterService extends ApiService {
   Future<List<Item>> retrieveItem(String marketId, String locationId) async {
    print("retrieveItem $marketId");
    final result = await dio
        .get("${AppConfig.shared.apiHttp}/allItemWithLatestPrice", 
        queryParameters: {"marketId": marketId, "locationId": locationId});
  print(result.data);
    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }
}