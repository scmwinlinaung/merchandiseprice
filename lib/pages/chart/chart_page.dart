//import 'package:fl_chart/fl_chart.dart';
//import 'package:flutter/material.dart';
//import 'package:get/get.dart';
////import 'package:google_mobile_ads/google_mobile_ads.dart';
//import 'package:myanmarmarketprice/common/utils/date_formation.dart';
//import 'package:myanmarmarketprice/common/widgets/empty_image.dart';
//import 'package:myanmarmarketprice/controllers/chart_controller.dart';
//import 'package:myanmarmarketprice/models/summary_of_item.dart';
//import 'package:myanmarmarketprice/pages/dashboard/widgets/item_searchable_drop_down_widget.dart';
//import '../../constants/ad_helper.dart';
//import '../../constants/color_constant.dart';

//class ChartPage extends StatefulWidget {
//  const ChartPage({super.key});

//  @override
//  State<ChartPage> createState() => _ChartPageState();
//}

//class _ChartPageState extends State<ChartPage> {
//  List<FlSpot> period1 = [];
//  List<FlSpot> period2 = [];
//  List<FlSpot> period3 = [];
//  List<FlSpot> period4 = [];
//  List<FlSpot> period5 = [];
//  List<FlSpot> period6 = [];
//  //InterstitialAd? interstitialAd;

//  bool isAdLoaded = false;

//  @override
//  void initState() {
//    //loadInterstitialAd();
//    super.initState();
//  }

//  //void loadInterstitialAd() {
//  //  Get.put(ChartController());
//  //  InterstitialAd.load(
//  //      adUnitId: AdHelper.interstitialAdUnitId,
//  //      request: const AdRequest(),
//  //      adLoadCallback: InterstitialAdLoadCallback(
//  //        // Called when an ad is successfully received.
//  //        onAdLoaded: (ad) {
//  //          // Keep a reference to the ad so you can show it later.

//  //          setState(() {
//  //            interstitialAd = ad;
//  //            isAdLoaded = true;
//  //          });
//  //          ad.fullScreenContentCallback = FullScreenContentCallback(
//  //            onAdDismissedFullScreenContent: (InterstitialAd ad) {
//  //              ad.dispose();
//  //              loadInterstitialAd(); // Load a new ad for the next time
//  //            },
//  //            onAdFailedToShowFullScreenContent:
//  //                (InterstitialAd ad, AdError error) {
//  //              print('Failed to show interstitial ad: $error');
//  //              ad.dispose();
//  //            },
//  //          );
//  //        },
//  //        // Called when an ad request failed.
//  //        onAdFailedToLoad: (LoadAdError error) {
//  //          print('InterstitialAd failed to load: $error');
//  //        },
//  //      ));
//  //}

//  @override
//  void dispose() {
//    //interstitialAd?.dispose();
//    super.dispose();
//  }

//  Widget bottomTitleWidgets(double value, TitleMeta meta) {
//    const style = TextStyle(
//      fontSize: 14,
//    );
//    String text = "";
//    int day = value.toInt();
//    if (day == 1) {
//      text = "1";
//    } else if (day == 5) {
//      text = "5";
//    } else if (day == 10) {
//      text = "10";
//    } else if (day == 15) {
//      text = "15";
//    } else if (day == 20) {
//      text = "20";
//    } else if (day == 25) {
//      text = "25";
//    } else if (day == 28) {
//      text = DateFormation().daysInCurrentMonth().toString();
//    }
//    return SideTitleWidget(
//      axisSide: meta.axisSide,
//      space: 4,
//      child: Text(text, style: style),
//    );
//  }

//  //void showInterstitialAd() async {
//  //  if (!interstitialAd.isBlank! && isAdLoaded) {
//  //    interstitialAd?.show();
//  //    setState(() {
//  //      interstitialAd = null;
//  //      isAdLoaded = false;
//  //    });
//  //  } else {
//  //    print('Interstitial ad is not yet loaded');
//  //  }
//  //}

//  Future<List<FlSpot>> calculateAvgPriceOfEachMonth(
//      String itemId, String locationId, String startDay, String endDay) async {
//    final controller = Get.find<ChartController>();
//    final startDate =
//        "${DateTime.now().year.toString()}-${DateTime.now().month.toString()}-$startDay 00:00:00";
//    final endDate =
//        "${DateTime.now().year.toString()}-${DateTime.now().month.toString()}-$endDay 24:00:00";

//    await controller.summaryOfAItemPrice(
//        itemId, locationId, startDate, endDate);
//    List<SummaryOfItem> summaryOfItem = controller.currencyPriceHistoryList;

//    List<FlSpot> spots = [];

//    for (var summary in summaryOfItem) {
//      // final avgTotal = (summary.priceHistory
//      //         .map((history) => history.sellPrice)
//      //         .reduce((value, element) => value + element)) /
//      //     summary.priceHistory.length;
//      final day = double.parse(summary.date
//          .toString()
//          .split("-")[2]
//          .split(" ")[0]); // get day from date

//      spots.addAll(summary.priceHistory
//          .map((history) => FlSpot(day, history.sellPrice))
//          .toList());
//    }

//    return spots;
//  }

//  Widget leftTitleWidgets(double value, TitleMeta meta) {
//    const style = TextStyle(fontSize: 14);

//    return SideTitleWidget(
//      axisSide: meta.axisSide,
//      child: Text(
//        '$value',
//        style: style,
//      ),
//    );
//  }

//  Future<void> fetchChartDate() async {
//    final controller = Get.find<ChartController>();
//    if (controller.item.value.id != "" &&
//        controller.item.value.locationId != "") {
//      controller.currencyPriceHistoryList.clear();
//      final avgPrice1 = await calculateAvgPriceOfEachMonth(
//          controller.item.value.id, controller.item.value.locationId, "1", "5");
//      final avgPrice2 = await calculateAvgPriceOfEachMonth(
//          controller.item.value.id,
//          controller.item.value.locationId,
//          "6",
//          "10");
//      final avgPrice3 = await calculateAvgPriceOfEachMonth(
//          controller.item.value.id,
//          controller.item.value.locationId,
//          "11",
//          "15");
//      final avgPrice4 = await calculateAvgPriceOfEachMonth(
//          controller.item.value.id,
//          controller.item.value.locationId,
//          "16",
//          "20");
//      final avgPrice5 = await calculateAvgPriceOfEachMonth(
//          controller.item.value.id,
//          controller.item.value.locationId,
//          "21",
//          "25");
//      final avgPrice6 = await calculateAvgPriceOfEachMonth(
//          controller.item.value.id,
//          controller.item.value.locationId,
//          "26",
//          DateFormation().daysInCurrentMonth().toString());
//      setState(() {
//        period1 = avgPrice1;
//        period2 = avgPrice2;
//        period3 = avgPrice3;
//        period4 = avgPrice4;
//        period5 = avgPrice5;
//        period6 = avgPrice6;
//      });
//    }
//  }

//  @override
//  Widget build(BuildContext context) {
//    return Padding(
//      padding: const EdgeInsets.fromLTRB(15, 10, 10, 10),
//      child: Column(
//        mainAxisAlignment: MainAxisAlignment.start,
//        crossAxisAlignment: CrossAxisAlignment.start,
//        children: [
//          Row(
//            children: [
//              // CustomSearchableDropDownWidget(
//              //   menus: ChartConstant.period,
//              //   value: ChartConstant.period[0],
//              //   function: (item) {
//              //     chartController.setPeriod(item!);
//              //   },
//              //   icon: const Icon(
//              //     Icons.calendar_month,
//              //     size: 25,
//              //   ),
//              // ),

//              //GetBuilder<ChartController>(
//              //    init: Get.find<ChartController>(),
//              //    builder: (controller) {
//              //      if (controller.marketList.isNotEmpty) {
//              //        return MarketSearchableDropDownWidget(
//              //          menus: controller.marketList,
//              //          value: controller.marketList[0],
//              //          function: (item) async {
//              //            controller.setMarketId(item!.id);
//              //            controller.itemList.clear();
//              //            await controller
//              //                .retrieveItem(controller.marketId.value);
//              //            if (controller.itemList.isNotEmpty) {
//              //              await fetchChartDate();
//              //            }
//              //          },
//              //          icon: const Icon(
//              //            Icons.shopping_basket,
//              //            size: 25,
//              //          ),
//              //        );
//              //      } else {
//              //        return const SizedBox.shrink();
//              //      }
//              //    }),
//              const SizedBox(
//                width: 10,
//              ),
//              GetBuilder<ChartController>(
//                  init: Get.find<ChartController>(),
//                  builder: (controller) {
//                    if (controller.itemList.isNotEmpty) {
//                      return ItemSearchableDropDownWidget(
//                        menus: controller.itemList,
//                        value: controller.itemList[0],
//                        function: (item) async {
//                          controller.setItem(item!);

//                          if (controller.itemList.isNotEmpty) {
//                            await fetchChartDate();
//                            //showInterstitialAd();
//                          }
//                        },
//                        icon: const Icon(
//                          Icons.attach_money,
//                          size: 25,
//                        ),
//                      );
//                    } else {
//                      return const SizedBox.shrink();
//                    }
//                  }),
//            ],
//          ),
//          const SizedBox(
//            height: 10,
//          ),
//          Chip(
//              color: const MaterialStatePropertyAll(ColorConstant.primary),
//              label: Text(
//                "${DateFormation().getMonthName(DateTime.now().month)},${DateTime.now().year}",
//                style: const TextStyle(
//                    fontSize: 16,
//                    color: Colors.white,
//                    fontWeight: FontWeight.bold),
//              )),
//          const SizedBox(
//            height: 20,
//          ),
//          SizedBox(
//              height: context.height * 0.5,
//              child: Padding(
//                  padding: const EdgeInsets.only(
//                    left: 10,
//                    right: 18,
//                    top: 10,
//                    bottom: 4,
//                  ),
//                  child: GetBuilder<ChartController>(
//                      init: Get.find<ChartController>(),
//                      initState: (state) {
//                        WidgetsBinding.instance
//                            .addPostFrameCallback((timeStamp) async {
//                          await state.controller?.retrieveMarket();
//                          await state.controller
//                              ?.retrieveItems();
//                          await fetchChartDate();
//                        });
//                      },
//                      builder: (controller) {
//                        if (controller.itemList.isNotEmpty) {
//                          return LineChart(
//                            LineChartData(
//                              lineTouchData:
//                                  const LineTouchData(enabled: false),
//                              lineBarsData: [
//                                LineChartBarData(
//                                  spots: [
//                                    ...period1,
//                                    ...period2,
//                                    ...period3,
//                                    ...period4,
//                                    ...period5,
//                                    ...period6,
//                                  ],
//                                  color: Colors.green,
//                                  isCurved: false,
//                                  barWidth: 3,
//                                  belowBarData: BarAreaData(
//                                    show: true,
//                                    gradient: LinearGradient(
//                                      colors: [
//                                        ColorConstant.primary.withOpacity(0.3),
//                                        ColorConstant.primary.withOpacity(0.5),
//                                      ],
//                                    ),
//                                  ),
//                                  dotData: const FlDotData(show: false),
//                                ),
//                              ],
//                              minY: 0,
//                              borderData: FlBorderData(
//                                show: false,
//                              ),
//                              titlesData: FlTitlesData(
//                                bottomTitles: AxisTitles(
//                                    sideTitles: SideTitles(
//                                      showTitles: true,
//                                      interval: 1,
//                                      getTitlesWidget: bottomTitleWidgets,
//                                    ),
//                                    axisNameSize: 30,
//                                    axisNameWidget: const Text(
//                                      "Day",
//                                      style: TextStyle(
//                                          fontSize: 16,
//                                          fontWeight: FontWeight.bold),
//                                    )),
//                                leftTitles: AxisTitles(
//                                    sideTitles: SideTitles(
//                                      showTitles: true,
//                                      getTitlesWidget: leftTitleWidgets,
//                                      interval: 1000,
//                                      reservedSize: 50,
//                                    ),
//                                    axisNameSize: 30,
//                                    axisNameWidget: const Text(
//                                      "Kyat",
//                                      style: TextStyle(
//                                          fontSize: 16,
//                                          fontWeight: FontWeight.bold),
//                                    )),
//                                topTitles: const AxisTitles(
//                                  sideTitles: SideTitles(showTitles: false),
//                                ),
//                                rightTitles: const AxisTitles(
//                                  sideTitles: SideTitles(showTitles: false),
//                                ),
//                              ),
//                              gridData: FlGridData(
//                                show: true,
//                                drawVerticalLine: false,
//                                horizontalInterval: 1,
//                                checkToShowHorizontalLine: (double value) {
//                                  return value == 1 ||
//                                      value == 6 ||
//                                      value == 4 ||
//                                      value == 5;
//                                },
//                              ),
//                            ),
//                          );
//                        } else {
//                          return const EmptyImage();
//                        }
//                      }))),
//        ],
//      ),
//    );
//  }
//}
