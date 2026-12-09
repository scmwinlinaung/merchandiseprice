import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
import 'package:myanmarmarketprice/common/utils/currency_flag.dart';
import 'package:myanmarmarketprice/constants/ad_helper.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/controllers/cbm_controller.dart';
import 'package:myanmarmarketprice/models/item.dart';

/// CBM Official Rate listing. CBM reference rates are national, so this page
/// has no state picker - the API stores the rates under NAYPYITAW and the
/// listing shows the latest price across locations.
class CbmListPage extends StatefulWidget {
  const CbmListPage({super.key});

  @override
  State<CbmListPage> createState() => _CbmListPageState();
}

class _CbmListPageState extends State<CbmListPage> {
  final BannerAd topBanner = BannerAd(
    adUnitId: AdHelper.banner1Id,
    size: AdSize.banner,
    request: const AdRequest(),
    listener: const BannerAdListener(),
  )..load();

  @override
  Widget build(BuildContext context) {
    final String marketId = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    final CbmController controller = Get.put(CbmController());
    final size = MediaQuery.of(context).size;
    final textScaler = MediaQuery.textScalerOf(context);

    // Responsive font sizes based on screen width
    final double fontSize = textScaler.scale(size.width * 0.035).clamp(12, 16);
    final double headerFontSize = textScaler.scale(size.width * 0.04).clamp(14, 18);
    final double dateFontSize = textScaler.scale(size.width * 0.038).clamp(13, 17);

    final date = DateTime.now().toIso8601String().split('T').first;

    return Scaffold(
      appBar: AppBar(
        title: const Text("CBM Official Rate", style: TextStyle(color: ColorConstant.light)),
        backgroundColor: ColorConstant.primary,
      ),
      body: GetBuilder<CbmController>(
        init: controller,
        initState: (_) async {
          if (marketId.isNotEmpty) {
            await controller.retrieveCbm(marketId, "");
          }
        },
        builder: (_) {
          return Obx(() {
            final list = controller.cbmList;
            final isLoading = controller.isLoading.value;
            final hasError = controller.hasError.value;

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
                  margin: EdgeInsets.only(
                    left: size.width * 0.03,
                    top: size.height * 0.02,
                    right: size.width * 0.03,
                  ),
                  padding: EdgeInsets.symmetric(
                    vertical: size.height * 0.015,
                    horizontal: size.width * 0.05,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: Text(
                    date,
                    style: TextStyle(
                      fontSize: dateFontSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                _buildTableHeader(size, fontSize),
                if (isLoading)
                  const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: ColorConstant.primary,
                      ),
                    ),
                  )
                else if (hasError || list.isEmpty)
                  Expanded(
                    child: Center(
                      child: Text(
                        hasError ? "Failed to load data" : "No CBM rate data found",
                        style: TextStyle(
                          fontSize: headerFontSize,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.03,
                        vertical: size.height * 0.015,
                      ),
                      separatorBuilder: (_, __) => SizedBox(height: size.height * 0.01),
                      itemCount: list.length,
                      itemBuilder: (_, index) {
                        final item = list[index];

                        return Animate(
                          effects: [
                            FadeEffect(duration: 300.ms),
                            const SlideEffect(begin: Offset(0.2, 0))
                          ],
                          child: InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                MerchandisePriceRoute.currencyHistory,
                                arguments: {
                                  "locationId": item.locationId,
                                  "itemId": item.id
                                },
                              );
                            },
                            borderRadius: BorderRadius.circular(12),
                            splashColor: ColorConstant.primary.withOpacity(0.1),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.015,
                                horizontal: size.width * 0.03,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        _buildFlag(item.name, fontSize),
                                        SizedBox(width: size.width * 0.015),
                                        Expanded(
                                          child: Text(
                                            item.name,
                                            style: TextStyle(
                                              fontSize: fontSize,
                                              color: Colors.black,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      item.unit,
                                      style: TextStyle(
                                        fontSize: fontSize,
                                        color: Colors.black,
                                      ),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          _formatNumber(item.buyPrice.toStringAsFixed(2)),
                                          style: TextStyle(
                                            fontSize: fontSize,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: size.width * 0.01),
                                        _buildStatusIcon(item.status),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          _formatNumber(item.sellPrice.toStringAsFixed(2)),
                                          style: TextStyle(
                                            fontSize: fontSize,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: size.width * 0.01),
                                        _buildStatusIcon(item.status),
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

  Widget _buildTableHeader(Size size, double fontSize) {
    return Container(
      margin: EdgeInsets.only(
        left: size.width * 0.03,
        top: size.height * 0.02,
        right: size.width * 0.03,
      ),
      padding: EdgeInsets.symmetric(
        vertical: size.height * 0.015,
        horizontal: size.width * 0.03,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              "CURRENCY",
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Text(
              "UNIT",
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Text(
              "BUY",
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Text(
              "SELL",
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlag(String currencyCode, double fontSize) {
    final flag = CurrencyFlag.emojiOf(currencyCode);
    if (flag == null) return const SizedBox.shrink();
    return Text(flag, style: TextStyle(fontSize: fontSize * 1.1));
  }

  Widget _buildStatusIcon(Status status) {
    switch (status) {
      case Status.UP:
        return const Icon(
          Icons.arrow_upward,
          color: ColorConstant.primary,
          size: 20,
        );
      case Status.DOWN:
        return const Icon(
          Icons.arrow_downward,
          color: ColorConstant.danger,
          size: 20,
        );
      default:
        return const Icon(
          Icons.remove_circle,
          color: Colors.grey,
          size: 20,
        );
    }
  }

  String _formatNumber(String value) {
    if (value.isEmpty) return '';

    // Remove all commas first to avoid double commas
    String cleanValue = value.replaceAll(',', '');

    // Try parsing to double
    double? number = double.tryParse(cleanValue);
    if (number == null) return value;

    // Format with commas
    final parts = cleanValue.split('.');
    String integerPart = parts[0];
    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    String formatted = '';
    int count = 0;

    for (int i = integerPart.length - 1; i >= 0; i--) {
      formatted = integerPart[i] + formatted;
      count++;
      if (count % 3 == 0 && i != 0) {
        formatted = ',$formatted';
      }
    }

    return formatted + decimalPart;
  }
}
