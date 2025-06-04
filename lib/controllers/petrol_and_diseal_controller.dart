import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/location.dart';

import '../models/summary_of_item.dart';
import '../services/petrol_and_diseal_service.dart';

class PetrolAndDisealController extends GetxController {
  var startDate = "".obs;
  var endDate = "".obs;
  var itemId = "".obs;
  var locationId = "".obs;
  var petrolAndDisealList = <Item>[].obs;
  var locationList = <Location>[].obs;
  var isLoading = false.obs;
  var hasError = false.obs;
  var petrolAndDisealPriceHistoryList = <SummaryOfItem>[].obs;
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

  Future<void> retrievePetrolAndDiseal(String marketId, String locationId) async {
    try {
      setLoading(true);
      hasError.value = false;
          final petrolAndDisealService = PetrolAndDisealService();
      petrolAndDisealList.value =
        await petrolAndDisealService.retrievePetrolAndDiseal(marketId, locationId);
    } catch (e) {
      hasError.value = true;
    } finally {
      setLoading(false);
    }
    update();
  }
  Future<void> summaryOfAItemPrice(String itemId, String locationId,
      String startDate, String endDate) async {
    try {
      isLoading.value = true;
      hasError.value = false;
      final petrolAndDisealService = PetrolAndDisealService();
      final summaryOfPriceHistory = await petrolAndDisealService
        .summaryOfAItemPrice(itemId, locationId, startDate, endDate);
      petrolAndDisealPriceHistoryList += summaryOfPriceHistory;
    } catch (e) {
      hasError.value = true;
    } finally {
      isLoading.value = false;
    }
    update();
  }
  Future<void> retrieveLocation()async {
    final petrolAndDisealService = PetrolAndDisealService();
    locationList.value = await petrolAndDisealService.retrieveLocation();
    setLocationId( locationList.first.id);
    update();
}
}
