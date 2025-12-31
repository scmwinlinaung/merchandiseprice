import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/api_service.dart';
import '../common/utils/app_config.dart';

class ConverterService extends ApiService {
  Future<List<Item>> retrieveItem(String marketId, String locationId) async {
    try {
      print("ConverterService: Fetching items for marketId=$marketId, locationId=$locationId");
      final result = await dio.get(
        "${AppConfig.shared.apiHttp}/allItemWithLatestPrice",
        queryParameters: {"marketId": marketId, "locationId": locationId},
      );
      print("ConverterService: Received ${result.data}");

      final items = (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
      print("ConverterService: Parsed ${items.length} items");
      return items;
    } catch (e) {
      print("ConverterService: Error fetching items - $e");
      rethrow;
    }
  }
}