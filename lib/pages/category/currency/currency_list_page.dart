import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
import 'package:myanmarmarketprice/constants/ad_helper.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/controllers/currency_controller.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:myanmarmarketprice/models/item.dart';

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
    final String marketId = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    final CurrencyController controller = Get.put(CurrencyController());

    final screenWidth = MediaQuery.of(context).size.width;
    final textScaler = MediaQuery.textScalerOf(context);
    final fontSize = textScaler.scale(15);
    final headerFontSize = textScaler.scale(16);
    final date = DateTime.now().toIso8601String().split('T').first;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Currency Prices", style: TextStyle(color: ColorConstant.light),),
        backgroundColor: ColorConstant.primary,
      ),
      body: GetBuilder<CurrencyController>(
        init: controller,
        initState: (_) async {
          if (marketId.isNotEmpty) {
            await controller.retrieveCurrency(marketId, "");
          }
        },
        builder: (_) {
          return Obx(() {
            final list = controller.currencyList;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: topBanner.size.width.toDouble(),
                  height: topBanner.size.height.toDouble(),
                  child: AdWidget(ad: topBanner),
                ),
              Container(
                margin: const EdgeInsets.only( left:10, top: 12),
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
                  const Expanded(child: Center(child: Text("No currency data found.")))
                else
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemCount: list.length,
                      itemBuilder: (_, index) {
                        final item = list[index];

                        return Animate(
                          effects: [FadeEffect(duration: 300.ms), SlideEffect(begin: const Offset(0.2, 0))],
                          child: InkWell(
                            onTap: () {
                              Navigator.pushNamed(context, MerchandisePriceRoute.currencyHistory, arguments: {
                                "locationId": item.locationId,
                                "itemId":item.id
                              });
                            },
                            borderRadius: BorderRadius.circular(12),
                            splashColor: ColorConstant.primary.withOpacity(0.1),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                      child: Text(item.name, style: TextStyle(fontSize: fontSize, color: Colors.black))),
                                  Expanded(
                                      child: Text(item.unit,
                                          style: TextStyle(fontSize: fontSize, color: Colors.black),
                                          textAlign: TextAlign.center)),
                                        Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          item.buyPrice.toStringAsFixed(2),
                                          style: TextStyle(fontSize: fontSize, color: Colors.black),
                                        ),
                                        const SizedBox(width: 4),
                                        if (item.status == Status.UP)
                                          const Icon(
                                            Icons.arrow_upward,
                                            color: ColorConstant.primary,
                                            size: 25,
                                          )
                                        else if (item.status == Status.DOWN)
                                          const Icon(
                                            Icons.arrow_downward,
                                            color: ColorConstant.danger,
                                            size: 25,
                                          )
                                        else
                                          const Icon(
                                            Icons.remove_circle,
                                            color: Colors.grey,
                                            size: 25,
                                          ),
                                      ],
                                    ),
                                  ),
                                    Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        item.sellPrice.toStringAsFixed(2),
                                        style: TextStyle(fontSize: fontSize, color: Colors.black),
                                      ),
                                      const SizedBox(width: 4),
                                      if (item.status == Status.UP)
                                        const Icon(
                                          Icons.arrow_upward,
                                          color: ColorConstant.primary,
                                          size: 25,
                                        )
                                      else if (item.status == Status.DOWN)
                                        const Icon(
                                          Icons.arrow_downward,
                                          color: ColorConstant.danger,
                                          size: 25,
                                        )
                                      else
                                        const Icon(
                                          Icons.remove_circle,
                                          color: Colors.grey,
                                          size: 25,
                                        ),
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
          Expanded(child: Text("CURRENCY", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black))),
          Expanded(child: Text("UNIT", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black), textAlign: TextAlign.center)),
          Expanded(child: Text("BUY", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black), textAlign: TextAlign.center)),
          Expanded(child: Text("SELL", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black), textAlign: TextAlign.center)),
        ],
      ),
    );
  }
}
