import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/currency_service.dart';
import '../models/summary_of_item.dart';

class CurrencyController extends GetxController {
  var startDate = "".obs;
  var endDate = "".obs;
  var itemId = "".obs;
  var locationId = "".obs;
  var currencyList = <Item>[].obs;
  var isLoading = false.obs;
  var hasError = false.obs;
  var currencyPriceHistoryList = <SummaryOfItem>[].obs;
  var selectedRowIndex = (-1).obs;

  void selectRow(int index) {
    selectedRowIndex.value = index;
  }

  void setStartDate(String date) {
    startDate.value = date;
  }

  void setEndDate(String date) {
    endDate.value = date;
  }

  void setItemId(String id) {
    itemId.value = id;
  }

  void setLocationId(String id) {
    locationId.value = id;
  }

  void setLoading(bool load) {
    isLoading.value = load;
  }

  Future<void> retrieveCurrency(String marketId, String locationId) async {
    try {
      isLoading.value = true;
      hasError.value = false;
      final currencyService = CurrencyService();
      currencyList.value = await currencyService.retrieveCurrency(marketId, locationId);
    } catch (e) {
      isLoading.value = false;
      hasError.value = true;
    } finally {
      isLoading.value = false;
    }
    update();
  }

  Future<void> summaryOfAItemPrice(String itemId, String locationId,
      String startDate, String endDate) async {
    try {
      isLoading.value = true;
      hasError.value = false;
      final currencyService = CurrencyService();
      final summaryOfPriceHistory = await currencyService.summaryOfAItemPrice(
      itemId, locationId, startDate, endDate);
      currencyPriceHistoryList += summaryOfPriceHistory;
    } catch (e) {
      hasError.value = true;
    } finally {
      isLoading.value = false;
    }
    update();
  }
}
