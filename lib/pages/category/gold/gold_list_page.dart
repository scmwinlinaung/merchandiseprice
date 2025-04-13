import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
//import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/widgets/empty_image.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:scrollable_table_view/scrollable_table_view.dart';

import '../../../common/routes/route_names.dart';
import '../../../controllers/gold_controller.dart';

class GoldListPage extends StatefulWidget {
  const GoldListPage({super.key});

  @override
  State<GoldListPage> createState() => _GoldListPageState();
}

class _GoldListPageState extends State<GoldListPage> {
  //InterstitialAd? interstitialAd;

  bool isAdLoaded = false;

  @override
  void initState() {
    //loadInterstitialAd();
    super.initState();
  }

  //void loadInterstitialAd() {
  //  InterstitialAd.load(
  //      adUnitId: AdHelper.interstitialAdUnitId,
  //      request: const AdRequest(),
  //      adLoadCallback: InterstitialAdLoadCallback(
  //        // Called when an ad is successfully received.
  //        onAdLoaded: (ad) {
  //          // Keep a reference to the ad so you can show it later.

  //          setState(() {
  //            interstitialAd = ad;
  //            isAdLoaded = true;
  //          });
  //          ad.fullScreenContentCallback = FullScreenContentCallback(
  //            onAdDismissedFullScreenContent: (InterstitialAd ad) {
  //              ad.dispose();
  //              loadInterstitialAd(); // Load a new ad for the next time
  //            },
  //            onAdFailedToShowFullScreenContent:
  //                (InterstitialAd ad, AdError error) {
  //              print('Failed to show interstitial ad: $error');
  //              ad.dispose();
  //            },
  //          );
  //        },
  //        // Called when an ad request failed.
  //        onAdFailedToLoad: (LoadAdError error) {
  //          print('InterstitialAd failed to load: $error');
  //        },
  //      ));
  //}

  @override
  void dispose() {
    //interstitialAd?.dispose();
    super.dispose();
  }

  //void showInterstitialAd() async {
  //  if (!interstitialAd.isBlank! && isAdLoaded) {
  //    interstitialAd?.show();
  //    setState(() {
  //      interstitialAd = null;
  //      isAdLoaded = false;
  //    });
  //  } else {
  //    print('Interstitial ad is not yet loaded');
  //  }
  //}

  @override
  Widget build(BuildContext context) {
    final String marketId =
        ModalRoute.of(context)!.settings.arguments as String;

    final GoldController goldController = Get.put(GoldController());
    return Scaffold(
        appBar: AppBar(),
        body: GetBuilder<GoldController>(
            init: goldController,
            initState: (state) async {
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                state.controller?.selectRow(-1);
                await state.controller?.retrieveGold(marketId);
              });
            },
            builder: (controller) {
              return Obx(() {
                var i = 0;
                if (controller.goldList.isNotEmpty) {
                  return ScrollableTableView(
                      headerBackgroundColor: Colors.grey.withOpacity(0.7),
                      // paginationController: paginationController,
                      headers: CategoryConstant.goldHeader.map((label) {
                        var widget = TableViewHeader(
                          width: context.screenWidth *
                              CategoryConstant.goldHeaderWidth[i],
                          textStyle: const TextStyle(
                              color: Colors.white, fontSize: 18),
                          label: label,
                        );
                        i++;
                        return widget;
                      }).toList(),
                      headerHeight: context.screenHeight * 0.06,
                      rows: [
                        if (goldController.goldList.isNotEmpty)
                          for (var j = 0;
                              j < goldController.goldList.length;
                              j++) ...[
                            TableViewRow(
                                onTap: () {
                                  controller.selectRow(j);
                                  Navigator.pushNamed(context,
                                      MerchandisePriceRoute.goldHistory,
                                      arguments: {
                                        "itemId": goldController.goldList[j].id,
                                        "locationId": goldController
                                            .goldList[j].locationId
                                      });
                                },
                                backgroundColor:
                                    j == controller.selectedRowIndex.value
                                        ? ColorConstant.primary.withOpacity(0.2)
                                        : Colors.transparent,
                                height: context.screenHeight / 16,
                                cells: [
                                  TableViewCell(
                                    child: Text(goldController.goldList[j].name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium).animate().fadeIn(duration: 500.ms).slideX(begin: -0.3),
                                  ),
                                  TableViewCell(
                                    child: Text(goldController.goldList[j].unit,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium).animate().fadeIn(duration: 500.ms).slideX(begin: -0.3),
                                  ),
                                  TableViewCell(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                            goldController.goldList[j].buyPrice
                                                .toString(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium).animate().fadeIn(duration: 500.ms).slideX(begin: -0.3),
                                        goldController.goldList[j].status ==
                                                Status.UP
                                            ? const Icon(
                                                Icons.arrow_upward,
                                                color: ColorConstant.primary,
                                                size: 25,
                                              )
                                            : const Icon(Icons.arrow_downward,
                                                color: ColorConstant.danger,
                                                size: 25)
                                      ],
                                    ),
                                  ),
                                  TableViewCell(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                            goldController.goldList[j].sellPrice
                                                .toString(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium).animate().fadeIn(duration: 500.ms).slideX(begin: -0.3),
                                        goldController.goldList[j].status ==
                                                Status.UP
                                            ? const Icon(
                                                Icons.arrow_upward,
                                                color: ColorConstant.primary,
                                                size: 25,
                                              )
                                            : const Icon(Icons.arrow_downward,
                                                color: ColorConstant.danger,
                                                size: 25)
                                      ],
                                    ),
                                  )
                                ]),
                          ],
                      ]);
                } else {
                  return const EmptyImage();
                }
              });
            }));
  }
}
