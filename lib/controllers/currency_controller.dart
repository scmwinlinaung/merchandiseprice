import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/currency_service.dart';

class CurrencyController extends GetxController {
  var currencyList = <Item>[].obs;

  Future<void> retrieveCurrency(String marketId) async {
    final currencyService = CurrencyService();
    currencyList.value = await currencyService.retrieveCurrency(marketId);
    update();
  }
}
