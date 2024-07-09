import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/category_service.dart';

class CategoryController extends GetxController {
  var marketList = <Market>[].obs;
  @override
  void onInit() {
    retrieveMarket();
    super.onInit();
  }

  Future<void> retrieveMarket() async {
    final categoryService = CategoryService();
    marketList.value = await categoryService.retrieveMarket();
    update(marketList);
  }
}
