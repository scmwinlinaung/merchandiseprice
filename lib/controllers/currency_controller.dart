import 'package:get/get.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/services/currency_service.dart';

class CurrencyController extends GetxController {
  var currencyList = <Item>[].obs;
  var currencyPriceHistoryList = <Item>[].obs;
  var selectedRowIndex = (-1).obs;

  void selectRow(int index) {
    if (index != selectedRowIndex.value) {
      selectedRowIndex.value = index;
    } else {
      selectedRowIndex.value = -1; // if user choose the selected row
    }
  }

  Future<void> retrieveCurrency(String marketId) async {
    final currencyService = CurrencyService();
    currencyList.value = await currencyService.retrieveCurrency(marketId);
    update();
  }

  Future<void> summaryOfAItemPrice(String itemId, String locationId,
      String startDate, String endDate) async {
    final currencyService = CurrencyService();
    currencyPriceHistoryList.value = await currencyService.summaryOfAItemPrice(
        itemId,
        locationId,
        DateFormation().convertDateToYYYYMMDDHHMMSSString(DateTime.now()),
        endDate);
    update();
  }
}
