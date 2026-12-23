import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/common/utils/interstitial_ad_manager.dart';
import 'package:myanmarmarketprice/common/widgets/custom_data_table.dart';
import 'package:myanmarmarketprice/common/widgets/custom_loading.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/pages/category/widgets/item_price_history_chart.dart';
import 'package:myanmarmarketprice/constants/ad_helper.dart';

import '../../../controllers/gold_controller.dart';

class GoldHistoryPage extends StatefulWidget {
  const GoldHistoryPage({super.key});

  @override
  State<GoldHistoryPage> createState() => _GoldHistoryPageState();
}

class _GoldHistoryPageState extends State<GoldHistoryPage> {
  final scrollController = ScrollController();
  Timer? debounce;

  late final BannerAd _topBanner;
  final interstitialAdManager = InterstitialAdManager();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(onScroll);

    _topBanner = BannerAd(
      adUnitId: AdHelper.banner1Id,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: const BannerAdListener(),
    )..load();

    interstitialAdManager.load();
    interstitialAdManager.showWhenReady();
  }

  void onScroll() async {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      if (debounce?.isActive ?? false) debounce?.cancel();
      final goldController = Get.find<GoldController>();
      goldController.setLoading(true);
      debounce = Timer(const Duration(milliseconds: 500), () async {
        goldController.setEndDate(DateFormation()
            .convertDateToYYYYMMDDString(DateFormation()
                .generateSpecifiedDaysBefore(
                    goldController.startDate.value, days: 1)));
        goldController.setStartDate(DateFormation().convertDateToYYYYMMDDString(
            DateFormation().generateSpecifiedDaysBefore(
                goldController.startDate.value,days: 5)));
        await goldController.summaryOfAItemPrice(
          goldController.itemId.value,
          goldController.locationId.value,
          "${goldController.startDate.value} 00:00:00",
          "${goldController.endDate.value} 24:00:00",
        );
        goldController.setLoading(false);
      });
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    debounce?.cancel();
    _topBanner.dispose();
    interstitialAdManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.textScalerOf(context);
    final Map arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    final GoldController goldController = Get.put(GoldController());

    return Scaffold(
      appBar: AppBar(),
      body: GetBuilder<GoldController>(
        init: goldController,
        initState: (state) async {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            state.controller?.goldPriceHistoryList.value = [];
            state.controller?.setStartDate(DateFormation()
                .convertDateToYYYYMMDDString(DateFormation()
                    .generateSpecifiedDaysBefore(DateTime.now().toString(),days: 5)));
            state.controller
                ?.setEndDate(DateFormation().convertDateToYYYYMMDDString(DateTime.now()));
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
          return Obx(() => Column(
                children: [
                  Container(
                    width: _topBanner.size.width.toDouble(),
                    height: _topBanner.size.height.toDouble(),
                    alignment: Alignment.center,
                    child: AdWidget(ad: _topBanner),
                  ),
                  ItemPriceHistoryChart(
                    itemId: arguments["itemId"],
                    locationId: arguments["locationId"],
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        ListView.builder(
                          controller: scrollController,
                          itemCount: goldController.goldPriceHistoryList.length,
                          itemBuilder: (context, j) {
                            return Padding(
                              padding: EdgeInsets.only(
                                  bottom: context.screenHeight * 0.01),
                              child: Card(
                                elevation: 2,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Chip(
                                      color: const WidgetStatePropertyAll(Colors.white70),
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
                                           
                                            child: Text(
                                              goldController.goldPriceHistoryList[j].name,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleLarge!
                                                  .copyWith(
                                                    fontSize:
                                                        textScaler.scale(18),
                                                        color: Colors.black
                                                  ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  context.screenWidth * 0.03),
                                          Flexible(
                                            child: Text(
                                              DateFormation()
                                                  .convertDateToYYYYMMDDString(
                                                goldController
                                                    .goldPriceHistoryList[j]
                                                    .date,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium!
                                                  .copyWith(
                                                    fontSize:
                                                        textScaler.scale(16),
                                                        color: Colors.black
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    CustomDataTable(
                                      headers:
                                          CategoryConstant.goldHistoryHeader,
                                      items: goldController
                                          .goldPriceHistoryList[j]
                                          .priceHistory,
                                      unit: goldController
                                          .goldPriceHistoryList[j].unit,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        if (controller.isLoading.value )
                          Positioned(
                            left: context.screenWidth * 0.4,
                            bottom:controller.goldPriceHistoryList.isEmpty ?context.screenHeight * 0.5 :  context.screenHeight * 0.02,
                            child: const CustomLoading(),
                          ),
                      ],
                    ),
                  ),
                ],
              ));
        },
      ),
    );
  }
}
