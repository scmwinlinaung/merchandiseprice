import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/widgets/empty_image.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/constants/ad_helper.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:scrollable_table_view/scrollable_table_view.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../common/routes/route_names.dart';
import '../../../controllers/gold_controller.dart';

class GoldListPage extends StatefulWidget {
  const GoldListPage({super.key});

  @override
  State<GoldListPage> createState() => _GoldListPageState();
}

class _GoldListPageState extends State<GoldListPage> {
  late final BannerAd _topBanner;

  @override
  void initState() {
    super.initState();

    _topBanner = BannerAd(
      adUnitId: AdHelper.banner1Id,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: const BannerAdListener(),
    )..load();
  }

  @override
  void dispose() {
    _topBanner.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String marketId = ModalRoute.of(context)!.settings.arguments as String;
    final GoldController goldController = Get.put(GoldController());
    final screenWidth = context.screenWidth;
    final screenHeight = context.screenHeight;

    final textScaler = MediaQuery.textScalerOf(context);
    final double headerFontSize = textScaler.scale(screenWidth * 0.045);
    final double cellFontSize = textScaler.scale(screenWidth * 0.040);
    final double iconSize = screenWidth * 0.06;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Gold Prices",
          style: TextStyle(
            fontSize: textScaler.scale(screenWidth * 0.05),
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: GetBuilder<GoldController>(
        init: goldController,
        initState: (state) async {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            state.controller?.selectRow(-1);
            await state.controller?.retrieveGold(marketId, "");
          });
        },
        builder: (controller) {
          return Obx(() {
            var i = 0;
            return Column(
              children: [
                // Banner Ad
                Container(
                  width: _topBanner.size.width.toDouble(),
                  height: _topBanner.size.height.toDouble(),
                  alignment: Alignment.center,
                  child: AdWidget(ad: _topBanner),
                ),

                // Table
                Expanded(
                  child: controller.goldList.isNotEmpty
                      ? ScrollableTableView(
                          headerBackgroundColor: Colors.grey.withOpacity(0.7),
                          headers: CategoryConstant.goldHeader.map((label) {
                            var widget = TableViewHeader(
                              width: screenWidth * CategoryConstant.goldHeaderWidth[i],
                              textStyle: TextStyle(
                                color: Colors.white,
                                fontSize: headerFontSize,
                                fontWeight: FontWeight.bold,
                              ),
                              label: label,
                            );
                            i++;
                            return widget;
                          }).toList(),
                          headerHeight: screenHeight * 0.06,
                          rows: List.generate(
                            goldController.goldList.length,
                            (j) {
                              final item = goldController.goldList[j];
                              final isSelected = j == controller.selectedRowIndex.value;

                              Icon statusIcon;
                              if (item.status == Status.UNCHANGE) {
                                statusIcon = Icon(
                                  Icons.remove_circle,
                                  color: Colors.grey,
                                  size: iconSize,
                                );
                              } else {
                                final isUp = item.status == Status.UP;
                                statusIcon = Icon(
                                  isUp ? Icons.arrow_upward : Icons.arrow_downward,
                                  color: isUp ? ColorConstant.primary : ColorConstant.danger,
                                  size: iconSize,
                                );
                              }

                              return TableViewRow(
                                onTap: () {
                                  controller.selectRow(j);
                                  Navigator.pushNamed(
                                    context,
                                    MerchandisePriceRoute.goldHistory,
                                    arguments: {
                                      "itemId": item.id,
                                      "locationId": item.locationId
                                    },
                                  );
                                },
                                backgroundColor: isSelected
                                    ? ColorConstant.primary.withOpacity(0.2)
                                    : Colors.transparent,
                                height: screenHeight / 14,
                                cells: [
                                  TableViewCell(

                                    child: Text(
                                      item.name,
                                      style: TextStyle(fontSize: cellFontSize),
                                    ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.3),
                                  ),
                                  TableViewCell(
                                    child: Text(
                                      item.unit,
                                      style: TextStyle(fontSize: cellFontSize),
                                    ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.3),
                                  ),
                                  TableViewCell(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          item.buyPrice.toString(),
                                          style: TextStyle(fontSize: cellFontSize),
                                        ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.3),
                                        statusIcon,
                                      ],
                                    ),
                                  ),
                                  TableViewCell(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          item.sellPrice.toString(),
                                          style: TextStyle(fontSize: cellFontSize),
                                        ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.3),
                                        statusIcon,
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        )
                      : const EmptyImage(),
                ),
              ],
            );
          });
        },
      ),
    );
  }
}
