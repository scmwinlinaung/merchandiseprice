import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/utils/currency_flag.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/common/utils/interstitial_ad_manager.dart';
import 'package:myanmarmarketprice/common/widgets/custom_data_table.dart';
import 'package:myanmarmarketprice/common/widgets/custom_loading.dart';
import 'package:myanmarmarketprice/constants/ad_helper.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/pages/category/widgets/item_price_history_chart.dart';

import '../../../controllers/currency_controller.dart';

class CurrencyHistoryPage extends StatefulWidget {
  const CurrencyHistoryPage({super.key});

  @override
  State<CurrencyHistoryPage> createState() => _CurrencyHistoryPageState();
}

class _CurrencyHistoryPageState extends State<CurrencyHistoryPage> {
  final scrollController = ScrollController();
  Timer? debounce;

  late final BannerAd topBanner;
  final interstitialAdManager = InterstitialAdManager();

  @override
  void initState() {
    scrollController.addListener(onScroll);

    topBanner = BannerAd(
      adUnitId: AdHelper.banner2Id,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: const BannerAdListener(),
    )..load();

    interstitialAdManager.load();
    interstitialAdManager.showWhenReady();

    super.initState();
  }

  void onScroll() async {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      if (debounce?.isActive ?? false) debounce?.cancel();
      final currencyController = Get.find<CurrencyController>();
      currencyController.setLoading(true);
      debounce = Timer(const Duration(milliseconds: 500), () async {
        currencyController.setEndDate(DateFormation()
            .convertDateToYYYYMMDDString(DateFormation()
                .generateSpecifiedDaysBefore(
                    currencyController.startDate.value, days: 1)));
        currencyController.setStartDate(DateFormation()
            .convertDateToYYYYMMDDString(DateFormation()
                .generateSpecifiedDaysBefore(
                    currencyController.startDate.value, days: 5)));

        await currencyController.summaryOfAItemPrice(
          currencyController.itemId.value,
          currencyController.locationId.value,
          "${currencyController.startDate.value} 00:00:00",
          "${currencyController.endDate.value} 24:00:00",
        );
        currencyController.setLoading(false);
      });
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    debounce?.cancel();
    topBanner.dispose();
    interstitialAdManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Map arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    final CurrencyController currencyController = Get.put(CurrencyController());

    return Scaffold(
      appBar: AppBar(),
      body: GetBuilder<CurrencyController>(
        init: currencyController,
        initState: (state) async {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            state.controller?.currencyPriceHistoryList.value = [];
            state.controller?.setStartDate(DateFormation()
                .convertDateToYYYYMMDDString(DateFormation()
                    .generateSpecifiedDaysBefore(DateTime.now().toString(),days: 5)));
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
                Column(
                  children: [
                    SizedBox(
                      width: topBanner.size.width.toDouble(),
                      height: topBanner.size.height.toDouble(),
                      child: AdWidget(ad: topBanner),
                    ),
                    ItemPriceHistoryChart(
                      itemId: arguments["itemId"],
                      locationId: arguments["locationId"],
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: currencyController
                            .currencyPriceHistoryList.length,
                        itemBuilder: (context, j) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Card(
                              elevation: 2,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Chip(
                                    color: const WidgetStatePropertyAll(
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
                                           
                                            child:Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Builder(builder: (_) {
                                                  final flag = CurrencyFlag
                                                      .emojiOf(currencyController
                                                          .currencyPriceHistoryList[j]
                                                          .name);
                                                  return Text(
                                                    flag ?? '',
                                                    style: TextStyle(
                                                      fontSize: MediaQuery.textScalerOf(context).scale(
                                                        Theme.of(context).textTheme.titleLarge?.fontSize ?? 20,
                                                      ),
                                                      color: Colors.black,
                                                    ),
                                                  );
                                                }),
                                                const SizedBox(width: 6),
                                                Text(
                                                  currencyController
                                                      .currencyPriceHistoryList[j]
                                                      .name,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontSize: MediaQuery.textScalerOf(context).scale(
                                                          Theme.of(context).textTheme.titleLarge?.fontSize ?? 20,
                                                        ),
                                                        color: Colors.black,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        const SizedBox(width: 10),
                                        Text(
                                          DateFormation()
                                              .convertDateToYYYYMMDDString(
                                            currencyController
                                                .currencyPriceHistoryList[j]
                                                .date,
                                          ),
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontSize: MediaQuery.textScalerOf(context).scale(
                                                  Theme.of(context).textTheme.titleMedium?.fontSize ?? 18,
                                                ),
                                                  color: Colors.black,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  CustomDataTable(
                                    headers: CategoryConstant
                                        .currencyHistoryHeader,
                                    items: currencyController
                                        .currencyPriceHistoryList[j]
                                        .priceHistory,
                                    unit: currencyController
                                        .currencyPriceHistoryList[j].unit,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                if (controller.isLoading.value)
                  Positioned(
                    left: context.screenWidth * 0.4,
                    bottom:controller.currencyPriceHistoryList.isEmpty ?context.screenHeight * 0.5 :  context.screenHeight * 0.02,
                    child: const CustomLoading(),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
