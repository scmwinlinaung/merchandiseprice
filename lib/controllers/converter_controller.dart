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

  // Resolve against the street Currency market only. The CBM Official Rate
  // market duplicates USD/THB/etc. at official peg rates, so a lookup over
  // every item would convert at CBM prices depending on row order.
  Item? getItemByName(String name) =>
      currencyItems.firstWhereOrNull((item) => item.name == name);
}
