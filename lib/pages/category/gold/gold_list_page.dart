import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/widgets/empty_image.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/constants/ad_helper.dart';
import 'package:myanmarmarketprice/controllers/gold_controller.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../common/routes/route_names.dart';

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
    final double fontSize = textScaler.scale(15);
    final double headerFontSize = textScaler.scale(16);
    final double iconSize = screenWidth * 0.06;
    final date = DateTime.now().toIso8601String().split('T').first;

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
        backgroundColor: ColorConstant.primary,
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
            final list = controller.goldList;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: _topBanner.size.width.toDouble(),
                  height: _topBanner.size.height.toDouble(),
                  child: AdWidget(ad: _topBanner),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 10, top: 12),
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: Text(
                    date,
                    style: TextStyle(
                      fontSize: headerFontSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                _buildTableHeader(fontSize),
                if (list.isEmpty)
                     const Expanded(child: Center(child: Text("No gold data found.")))
                else
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemCount: list.length,
                      itemBuilder: (_, index) {
                        final item = list[index];
                        final isSelected = index == controller.selectedRowIndex.value;

                        final statusIcon = item.status == Status.UNCHANGE
                            ? Icon(Icons.remove_circle, color: Colors.grey, size: iconSize)
                            : Icon(
                                item.status == Status.UP ? Icons.arrow_upward : Icons.arrow_downward,
                                color: item.status == Status.UP ? ColorConstant.primary : ColorConstant.danger,
                                size: iconSize,
                              );

                        return Animate(
                          effects: [FadeEffect(duration: 300.ms), SlideEffect(begin: const Offset(0.2, 0))],
                          child: InkWell(
                            onTap: () {
                              controller.selectRow(index);
                              Navigator.pushNamed(
                                context,
                                MerchandisePriceRoute.goldHistory,
                                arguments: {
                                  "itemId": item.id,
                                  "locationId": item.locationId,
                                },
                              );
                            },
                            borderRadius: BorderRadius.circular(12),
                            splashColor: ColorConstant.primary.withOpacity(0.1),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: Text(item.name, style: TextStyle(fontSize: fontSize))),
                                  Expanded(
                                    child: Text(
                                      item.unit,
                                      style: TextStyle(fontSize: fontSize),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(item.buyPrice.toStringAsFixed(2), style: TextStyle(fontSize: fontSize)),
                                        statusIcon,
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(item.sellPrice.toStringAsFixed(2), style: TextStyle(fontSize: fontSize)),
                                        statusIcon,
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            );
          });
        },
      ),
    );
  }

  Widget _buildTableHeader(double fontSize) {
    return Container(
      margin: const EdgeInsets.only(left: 12, top: 10, right: 12),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text("GOLD", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold))),
          Expanded(child: Text("UNIT", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
          Expanded(child: Text("BUY", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
          Expanded(child: Text("SELL", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
        ],
      ),
    );
  }
}
