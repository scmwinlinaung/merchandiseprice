import 'package:get/get.dart';
import 'package:myanmarmarketprice/services/chart_service.dart';

class ChartController extends GetxController {
  var itemNameList = <String>[].obs;
  @override
  void onInit() {
    retrieveItemName();
    super.onInit();
  }

  Future<void> retrieveItemName() async {
    final chartService = ChartService();
    itemNameList.value = await chartService.retrieveItemName();
    update();
  }
}
