import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/currency_service.dart';

import '../models/summary_of_item.dart';

class CurrencyController extends GetxController {
  var currencyList = <Item>[].obs;
  var currencyPriceHistoryList = <SummaryOfItem>[].obs;
  var selectedRowIndex = (-1).obs;
  var numberOfDays = (0).obs;

  void selectRow(int index) {
    selectedRowIndex.value = index;
  }

  void updateNumberOfDays() {
    numberOfDays.value += 5;
  }

  Future<void> retrieveCurrency(String marketId) async {
    final currencyService = CurrencyService();
    currencyList.value = await currencyService.retrieveCurrency(marketId);
    update();
  }

  Future<void> summaryOfAItemPrice(String itemId, String locationId,
      String startDate, String endDate) async {
    final currencyService = CurrencyService();
    final summaryOfPriceHistory = await currencyService.summaryOfAItemPrice(
        itemId, locationId, startDate, endDate);
    currencyPriceHistoryList.addAll(summaryOfPriceHistory);
    update();
  }
}
