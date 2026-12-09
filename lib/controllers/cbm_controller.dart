import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/currency_service.dart';

class CbmController extends GetxController {
  var cbmList = <Item>[].obs;
  var isLoading = false.obs;
  var hasError = false.obs;

  Future<void> retrieveCbm(String marketId, String locationId) async {
    try {
      isLoading.value = true;
      hasError.value = false;
      final currencyService = CurrencyService();
      cbmList.value = await currencyService.retrieveCurrency(marketId, locationId);
    } catch (e) {
      isLoading.value = false;
      hasError.value = true;
    } finally {
      isLoading.value = false;
    }
    update();
  }
}
