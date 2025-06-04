import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';

import '../models/summary_of_item.dart';
import '../services/gold_service.dart';

class GoldController extends GetxController {
  var startDate = "".obs;
  var endDate = "".obs;
  var itemId = "".obs;
  var locationId = "".obs;
  var goldList = <Item>[].obs;
  var isLoading = false.obs;
  var hasError = false.obs;
  var goldPriceHistoryList = <SummaryOfItem>[].obs;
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

  Future<void> retrieveGold(String marketId, String locationId) async {
    try{
      isLoading.value = true;
      hasError.value = false;
      final goldService = GoldService();
      goldList.value = await goldService.retrieveGold(marketId, locationId);
    } catch (e) {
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
      final goldService = GoldService();
      final summaryOfPriceHistory = await goldService.summaryOfAItemPrice(
      itemId, locationId, startDate, endDate);
      goldPriceHistoryList += summaryOfPriceHistory;
    } catch (e) {
      hasError.value = true;
    } finally {
      isLoading.value = false;
    }
   
    update();
  }
}
