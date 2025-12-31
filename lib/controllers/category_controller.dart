import 'package:get/get.dart';
//import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/category_service.dart';

class CategoryController extends GetxController {
  var categoryList = <Market>[].obs;
  //BannerAd? bannerAd;

  @override
  void onInit() {
    retrieveMarket();
    //BannerAd(
      //adUnitId: AdHelper.banner1Id,
      //request: const AdRequest(),
      //size: AdSize.banner,
      //listener: BannerAdListener(
        //onAdLoaded: (ad) {
          //bannerAd = ad as BannerAd;
          //update();
        //},
        //onAdFailedToLoad: (ad, err) {
          //ad.dispose();
        //},
      //),
    //).load();
    super.onInit();
  }

  @override
  void dispose() {
    //bannerAd?.dispose();
    super.dispose();
  }

  Future<void> retrieveMarket() async {
    try {
      final categoryService = CategoryService();
      categoryList.value = await categoryService.retrieveMarket();
      print("CategoryController: Loaded ${categoryList.length} categories");
      update();
    } catch (e) {
      print("CategoryController: Error - $e");
      categoryList.value = [];
      update();
    }
  }
}
