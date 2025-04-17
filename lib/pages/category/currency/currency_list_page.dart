import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/constants/ad_helper.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/controllers/currency_controller.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:scrollable_table_view/scrollable_table_view.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../common/routes/route_names.dart';
import '../../../common/widgets/empty_image.dart';

class CurrencyListPage extends StatefulWidget {
  const CurrencyListPage({super.key});

  @override
  State<CurrencyListPage> createState() => _CurrencyListPageState();
}

class _CurrencyListPageState extends State<CurrencyListPage> {
  final BannerAd topBanner = BannerAd(
    adUnitId: AdHelper.banner1Id,
    size: AdSize.banner,
    request: const AdRequest(),
    listener: const BannerAdListener(),
  )..load();

  @override
  Widget build(BuildContext context) {
    final String marketId = ModalRoute.of(context)!.settings.arguments as String;
    final CurrencyController currencyController = Get.put(CurrencyController());

    final screenWidth = context.screenWidth;
    final screenHeight = context.screenHeight;
    final fontSize = screenWidth * 0.038;
    final iconSize = screenWidth * 0.045;
    final headerFontSize = screenWidth * 0.042;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Currency Prices",
          style: TextStyle(
            fontSize: MediaQuery.textScalerOf(context).scale(screenWidth * 0.05),
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        elevation: 0,
        backgroundColor: ColorConstant.primary.withOpacity(0.9),
      ),
      body: GetBuilder<CurrencyController>(
        init: currencyController,
        initState: (state) {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            state.controller?.selectRow(-1);
            await state.controller?.retrieveCurrency(marketId);
          });
        },
        builder: (controller) {
          return Obx(() {
            if (currencyController.currencyList.isEmpty) {
              return const EmptyImage();
            }

            int i = 0;

            return Column(
              children: [
                Container(
                  width: topBanner.size.width.toDouble(),
                  height: topBanner.size.height.toDouble(),
                  alignment: Alignment.center,
                  child: AdWidget(ad: topBanner),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.015),
                    child: ScrollableTableView(
                      headerBackgroundColor: Colors.grey.withOpacity(0.7),
                      headers: CategoryConstant.currencyHeader.map((label) {
                        var header = TableViewHeader(
                          width: screenWidth * CategoryConstant.currencyHeaderWidth[i],
                          textStyle: TextStyle(
                            color: Colors.white,
                            fontSize: MediaQuery.textScalerOf(context).scale(headerFontSize),
                            fontWeight: FontWeight.bold,
                          ),
                          label: label,
                        );
                        i++;
                        return header;
                      }).toList(),
                      headerHeight: screenHeight * 0.06,
                      rows: List.generate(
                        currencyController.currencyList.length,
                        (j) {
                          final currency = currencyController.currencyList[j];
                          final isSelected = j == controller.selectedRowIndex.value;

                          return TableViewRow(
                            onTap: () {
                              controller.selectRow(j);
                              Navigator.pushNamed(
                                context,
                                MerchandisePriceRoute.currencyHistory,
                                arguments: {
                                  "itemId": currency.id,
                                  "locationId": currency.locationId,
                                },
                              );
                            },
                            backgroundColor: isSelected
                                ? ColorConstant.primary.withOpacity(0.2)
                                : Colors.transparent,
                            height: screenHeight * 0.065,
                            cells: [
                              TableViewCell(
                                child: Text(
                                  currency.name,
                                  style: TextStyle(
                                    fontSize: MediaQuery.textScalerOf(context).scale(fontSize),
                                  ),
                                )
                                    .animate()
                                    .fadeIn(duration: 500.ms)
                                    .slideX(begin: -0.3),
                              ),
                              TableViewCell(
                                child: Text(
                                  currency.unit,
                                  style: TextStyle(
                                    fontSize: MediaQuery.textScalerOf(context).scale(fontSize),
                                  ),
                                )
                                    .animate()
                                    .fadeIn(duration: 500.ms)
                                    .slideX(begin: -0.3),
                              ),
                              TableViewCell(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      currency.buyPrice.toString(),
                                      style: TextStyle(
                                        fontSize: MediaQuery.textScalerOf(context).scale(fontSize),
                                      ),
                                    ),
                                    Icon(
                                      currency.status == Status.UP
                                          ? Icons.arrow_upward
                                          : Icons.arrow_downward,
                                      color: currency.status == Status.UP
                                          ? ColorConstant.primary
                                          : ColorConstant.danger,
                                      size: iconSize,
                                    ),
                                  ],
                                )
                                    .animate()
                                    .fadeIn(duration: 500.ms)
                                    .slideX(begin: -0.3),
                              ),
                              TableViewCell(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      currency.sellPrice.toString(),
                                      style: TextStyle(
                                        fontSize: MediaQuery.textScalerOf(context).scale(fontSize),
                                      ),
                                    ),
                                    Icon(
                                      currency.status == Status.UP
                                          ? Icons.arrow_upward
                                          : Icons.arrow_downward,
                                      color: currency.status == Status.UP
                                          ? ColorConstant.primary
                                          : ColorConstant.danger,
                                      size: iconSize,
                                    ),
                                  ],
                                )
                                    .animate()
                                    .fadeIn(duration: 500.ms)
                                    .slideX(begin: -0.3),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            );
          });
        },
      ),
    );
  }
}
