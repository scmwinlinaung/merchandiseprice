import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/location.dart';

import '../models/summary_of_item.dart';
import '../services/vegetable_service.dart';

class VegetableController extends GetxController {
  var startDate = "".obs;
  var endDate = "".obs;
  var itemId = "".obs;
  var locationId = "".obs;
  var vegetableList = <Item>[].obs;
  var locationList = <Location>[].obs;
  var isLoading = false.obs;
  var hasError = false.obs;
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

  Future<void> retrieveLocation()async {
    try {
      setLoading(true);
      hasError.value = false;
      final vegetableService = VegetableService();
      locationList.value = await vegetableService.retrieveLocation();
      setLocationId(locationList.first.id);
    } catch (e) {
      hasError.value = true;
    } finally {
      setLoading(false);
    }
    update();
}

  Future<void> retrieveVegetable(String marketId, String locationId) async {
    try {
      isLoading.value = true;
      hasError.value = false;
      final vegetableService = VegetableService();
      vegetableList.value = await vegetableService.retrieveVegetable(marketId, locationId);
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
        final vegetableService = VegetableService();
        final summaryOfPriceHistory = await vegetableService.summaryOfAItemPrice(
            itemId, locationId, startDate, endDate);
        vegetablePriceHistoryList += summaryOfPriceHistory;
    } 
    catch (e) {
      hasError.value = true;
    }
    finally {
      isLoading.value = false;
    }
   
    update();
  }
}
