import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/summary_of_item.dart';
import 'package:myanmarmarketprice/services/api_service.dart';
import '../common/utils/app_config.dart';

class CurrencyService extends ApiService {
  Future<List<Item>> retrieveCurrency(String marketId, String locationId) async {
    try {
      final result = await dio.get(
        "${AppConfig.shared.apiHttp}/allItemWithLatestPrice",
        queryParameters: {
          "marketId": marketId,
          "locationId": locationId,
        },
      );
      return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
    } catch (e, stackTrace) {
      print("❌ Error retrieving currency list: $e");
      print(stackTrace);
      return [];
    }
  }

  Future<List<SummaryOfItem>> summaryOfAItemPrice(
    String itemId,
    String locationId,
    String startDate,
    String endDate,
  ) async {
    try {
      final result = await dio.get(
        "${AppConfig.shared.apiHttp}/summaryOfAItemPrice",
        queryParameters: {
          "itemId": itemId,
          "locationId": locationId,
          "startDate": startDate,
          "endDate": endDate,
        },
      );

      return (result.data as Iterable)
          .map((e) => SummaryOfItem.fromJson(e))
          .toList();
    } catch (e, stackTrace) {
      print("❌ Error retrieving summary of item price: $e");
      print(stackTrace);
      return [];
    }
  }
   Future<List<Item>> retrieveItem(String marketId, String locationId) async {
    final result = await dio
        .get("${AppConfig.shared.apiHttp}/allItemWithLatestPrice",
        queryParameters: {
          "marketId": marketId,
          "locationId": locationId
        });

    return (result.data as Iterable).map((e) => Item.fromJson(e)).toList();
  }
}
