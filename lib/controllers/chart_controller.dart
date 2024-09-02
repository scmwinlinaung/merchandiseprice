import 'package:get/get.dart';
import 'package:myanmarmarketprice/constants/chart_constant.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/chart_service.dart';

import '../models/summary_of_item.dart';

class ChartController extends GetxController {
  var itemList = <Item>[].obs;
  var marketList = <Market>[].obs;
  var marketId = "".obs;
  var item = Item.empty().obs;
  var period = ChartConstant.period[0].obs;
  var currencyPriceHistoryList = <SummaryOfItem>[].obs;
  @override
  void onInit() async {
    super.onInit();
  }

  void setMarketId(String id) {
    marketId.value = id;
  }

  void setItem(Item item) {
    item = item;
  }

  void setPeriod(String time) {
    period.value = time;
  }

  Future<void> retrieveMarket() async {
    final chartService = ChartService();
    marketList.value = await chartService.retrieveMarket();
    marketId.value = marketList[0].id;
    update();
  }

  Future<void> retrieveItem(String marketId) async {
    final chartService = ChartService();
    itemList.value = await chartService.retrieveItem(marketId);
    item.value = itemList[0];
    update();
  }

  Future<void> summaryOfAItemPrice(String itemId, String locationId,
      String startDate, String endDate) async {
    final chartService = ChartService();
    final summaryOfPriceHistory = await chartService.summaryOfAItemPrice(
        itemId, locationId, startDate, endDate);
    currencyPriceHistoryList.value = summaryOfPriceHistory;
    update();
  }
}
