import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';

import '../models/summary_of_item.dart';
import '../services/vegetable_service.dart';

class VegetableController extends GetxController {
  var startDate = "".obs;
  var endDate = "".obs;
  var itemId = "".obs;
  var locationId = "".obs;
  var vegetableList = <Item>[].obs;
  var isLoading = false.obs;
  var vegetablePriceHistoryList = <SummaryOfItem>[].obs;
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

  Future<void> retrieveVegetable(String marketId) async {
    final vegetableService = VegetableService();
    vegetableList.value = await vegetableService.retrieveVegetable(marketId);
    update();
  }

  Future<void> summaryOfAItemPrice(String itemId, String locationId,
      String startDate, String endDate) async {
    final vegetableService = VegetableService();
    final summaryOfPriceHistory = await vegetableService.summaryOfAItemPrice(
        itemId, locationId, startDate, endDate);
    vegetablePriceHistoryList += summaryOfPriceHistory;
    update();
  }
}
