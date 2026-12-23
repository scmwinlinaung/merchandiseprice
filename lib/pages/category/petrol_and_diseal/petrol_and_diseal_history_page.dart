import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart'; // <-- Added
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/common/utils/interstitial_ad_manager.dart';
import 'package:myanmarmarketprice/common/widgets/custom_data_table.dart';
import 'package:myanmarmarketprice/common/widgets/custom_loading.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/pages/category/widgets/item_price_history_chart.dart';

import '../../../constants/ad_helper.dart';
import '../../../controllers/petrol_and_diseal_controller.dart';

// ... (imports remain unchanged)

class PetrolAndDisealHistoryPage extends StatefulWidget {
  const PetrolAndDisealHistoryPage({super.key});

  @override
  State<PetrolAndDisealHistoryPage> createState() =>
      _PetrolAndDisealHistoryPageState();
}

class _PetrolAndDisealHistoryPageState
    extends State<PetrolAndDisealHistoryPage> {
  final scrollController = ScrollController();
  Timer? debounce;

  BannerAd? _bannerAd;
  final interstitialAdManager = InterstitialAdManager();

  @override
  void initState() {
    scrollController.addListener(onScroll);
    super.initState();
    _loadBannerAd();
    interstitialAdManager.load();
    interstitialAdManager.showWhenReady();
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: AdHelper.banner2Id,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          setState(() {});
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
        },
      ),
    )..load();
  }

  void onScroll() async {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      if (debounce?.isActive ?? false) debounce?.cancel();
      final petrolAndDisealController = Get.find<PetrolAndDisealController>();
      petrolAndDisealController.setLoading(true);
      debounce = Timer(const Duration(milliseconds: 500), () async {
        petrolAndDisealController
            .setEndDate(DateFormation()
            .convertDateToYYYYMMDDString(DateFormation()
                .generateSpecifiedDaysBefore(
                    petrolAndDisealController.startDate.value, days: 1)));
        petrolAndDisealController.setStartDate(DateFormation()
            .convertDateToYYYYMMDDString(DateFormation()
                .generateSpecifiedDaysBefore(
                    petrolAndDisealController.startDate.value,days: 5)));

        await petrolAndDisealController.summaryOfAItemPrice(
          petrolAndDisealController.itemId.value,
          petrolAndDisealController.locationId.value,
          "${petrolAndDisealController.startDate.value} 00:00:00",
          "${petrolAndDisealController.endDate.value} 24:00:00",
        );
        petrolAndDisealController.setLoading(false);
      });
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    debounce?.cancel();
    _bannerAd?.dispose();
    interstitialAdManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.textScalerOf(context);
    final Map arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    final PetrolAndDisealController petrolAndDisealController =
        Get.put(PetrolAndDisealController());

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          if (_bannerAd != null)
            SizedBox(
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
          ItemPriceHistoryChart(
            itemId: arguments["itemId"],
            locationId: arguments["locationId"],
          ),
          Expanded(
            child: GetBuilder<PetrolAndDisealController>(
              init: petrolAndDisealController,
              initState: (state) async {
                WidgetsBinding.instance.addPostFrameCallback((_) async {
                  state.controller?.petrolAndDisealPriceHistoryList.value = [];
                  state.controller?.setStartDate(DateFormation()
                      .convertDateToYYYYMMDDString(DateFormation()
                          .generateSpecifiedDaysBefore(
                              DateTime.now().toString(),days: 5)));
                  state.controller?.setEndDate(
                      DateFormation().convertDateToYYYYMMDDString(DateTime.now()));
                  state.controller?.setItemId(arguments["itemId"]);
                  state.controller?.setLocationId(arguments["locationId"]);
                  await state.controller?.summaryOfAItemPrice(
                    state.controller!.itemId.value,
                    state.controller!.locationId.value,
                    "${state.controller!.startDate.value} 00:00:00",
                    "${state.controller!.endDate.value} 24:00:00",
                  );
                });
              },
              builder: (controller) {
                return Obx(
                  () => Stack(
                    children: [
                      ListView.builder(
                        controller: scrollController,
                        itemCount: petrolAndDisealController
                            .petrolAndDisealPriceHistoryList.length,
                        itemBuilder: (context, j) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Card(
                              elevation: 2,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Chip(
                                    color: const MaterialStatePropertyAll(
                                        Colors.white70),
                                    label: Row(
                                      children: [
                                       Container(
                                            padding:const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                               color:
                                                ColorConstant.primary.withOpacity(0.5),
                                            ),
                                           
                                            child:Text(
                                            petrolAndDisealController
                                                .petrolAndDisealPriceHistoryList[j]
                                                .name,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleLarge
                                                ?.copyWith(
                                                  fontSize: textScaler.scale(
                                                    Theme.of(context)
                                                            .textTheme
                                                            .titleLarge
                                                            ?.fontSize ??
                                                        20,
                                                      
                                                  ),
                                                  color: Colors.black
                                                ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          DateFormation()
                                              .convertDateToYYYYMMDDString(
                                            petrolAndDisealController
                                                .petrolAndDisealPriceHistoryList[j]
                                                .date,
                                          ),
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontSize: textScaler.scale(
                                                  Theme.of(context)
                                                          .textTheme
                                                          .titleMedium
                                                          ?.fontSize ??
                                                      16,
                                                ),
                                                color: Colors.black
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  CustomDataTable(
                                    headers: CategoryConstant
                                        .petrolAndDisealHistoryHeader,
                                    items: petrolAndDisealController
                                        .petrolAndDisealPriceHistoryList[j]
                                        .priceHistory,
                                    unit: petrolAndDisealController
                                        .petrolAndDisealPriceHistoryList[j].unit,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      if (controller.isLoading.value)
                        Positioned(
                          left: context.screenWidth * 0.4,
                          bottom:controller.petrolAndDisealPriceHistoryList.isEmpty ?context.screenHeight * 0.5 :  context.screenHeight * 0.02,
                          child: const CustomLoading(),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

