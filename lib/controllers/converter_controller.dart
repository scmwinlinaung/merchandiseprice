import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/converter_service.dart';
class ConverterController extends GetxController {
  var items = <Item>[].obs;

  Future<void> retrieveItems() async {
    final converterService = ConverterService();
    items.value = await converterService.retrieveItem("");
    items.insert(0, Item.MMK());
    update();
  }

  List<Item> get currencyItems =>
      items.where((item) => !item.name.toLowerCase().contains("gold")).toList();

  List<Item> get goldItems =>
      items.where((item) => item.name.toLowerCase().contains("gold")).toList();

  Item? getItemByName(String name) => items.firstWhereOrNull((item) => item.name == name);
}
