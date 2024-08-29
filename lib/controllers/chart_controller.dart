import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/chart_service.dart';

class ChartController extends GetxController {
  var itemNameList = <String>[].obs;
  var marketList = <Market>[].obs;
  var marketId = "".obs;
  @override
  void onInit() async {
    await retrieveMarket();
    await retrieveItemName(marketId.value);
    super.onInit();
  }

  void setMarketId(String id) async {
    marketId.value = id;
  }

  Future<void> retrieveMarket() async {
    final chartService = ChartService();
    marketList.value = await chartService.retrieveMarket();
    marketId.value = marketList[0].id;
    update();
  }

  Future<void> retrieveItemName(String marketId) async {
    final chartService = ChartService();
    itemNameList.value = await chartService.retrieveItemName(marketId);
    update();
  }
}
