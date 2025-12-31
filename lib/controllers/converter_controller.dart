import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/converter_service.dart';
class ConverterController extends GetxController {
  var items = <Item>[].obs;

  Future<void> retrieveItems(String marketId, String locationId) async {
    try {
      final converterService = ConverterService();
      items.value = await converterService.retrieveItem(marketId, locationId);
      items.insert(0, Item.MMK());
      print("ConverterController: Loaded ${items.length} items");
      update();
    } catch (e) {
      print("ConverterController: Error - $e");
      items.value = [];
      update();
    }
  }

  List<Item> get currencyItems =>
      items.where((item) => item.marketName == "Currency").toList();

  List<Item> get goldItems =>
      items.where((item) => item.marketName == "Gold Price").toList();

  Item? getItemByName(String name) => items.firstWhereOrNull((item) => item.name == name);
}
