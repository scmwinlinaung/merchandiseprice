import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/location.dart';
import '../../../common/routes/route_names.dart';
import '../../../constants/ad_helper.dart';
import '../../../controllers/vegetable_controller.dart';

// Items display in Myanmar with an icon; item.name stays the API enum value.
const Map<String, String> vegetableDisplayNames = {
  'CONE': '🌽 ပြောင်းဖူး',
  'PALM OIL': '🛢️ ပါမဆီ',
  'PAW SAN MWE': '🍚 ပေါ်ဆန်းမွှေး',
  'PAW SAN YIN': '🍚 ပေါ်ဆန်းရင်',
  'MANAW THUKHA': '🍚 မနောသုခ',
  'ERAMIN': '🍚 ဧရာမင်း',
  'RATANA TOE': '🍚 ရတနာတိုး',
};

class VegetableListPage extends StatefulWidget {
  const VegetableListPage({super.key});

  @override
  State<VegetableListPage> createState() => _VegetableListPageState();
}

class _VegetableListPageState extends State<VegetableListPage> {
  BannerAd? _bannerAd;

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: AdHelper.banner1Id,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => setState(() {}),
        onAdFailedToLoad: (ad, error) => ad.dispose(),
      ),
    )..load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String marketId = ModalRoute.of(context)!.settings.arguments as String;
    final controller = Get.put(VegetableController());
    final textScaler = MediaQuery.textScalerOf(context);
    final fontSize = textScaler.scale(15);
    final headerFontSize = textScaler.scale(16);
    final date = DateTime.now().toIso8601String().split('T').first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vegetable Prices', style: TextStyle(color: Colors.white)),
        backgroundColor: ColorConstant.primary,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_bannerAd != null)
            SizedBox(
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),

          // Location Dropdown
          GetBuilder<VegetableController>(
            init: controller,
            initState: (state) async {
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                await state.controller?.retrieveLocation();
                await state.controller?.retrieveVegetable(marketId, state.controller!.locationId.value);
              });
            },
            builder: (_) {
              return Padding(
                padding: const EdgeInsets.all(12.0),
                child: Obx(() {
                  return DropdownButtonFormField<Location>(
                    value: controller.locationList.firstWhereOrNull((l) => l.id == controller.locationId.value),
                    items: controller.locationList.map((location) {
                      return DropdownMenuItem(
                        value: location,
                        child: Text(location.state, style: TextStyle(fontSize: fontSize, color: Colors.black)),
                      );
                    }).toList(),
                    decoration: const InputDecoration(
                      labelText: 'Select Location',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) {
                      if (val != null) {
                        controller.setLocationId(val.id);
                        controller.retrieveVegetable(marketId, val.id);
                      }
                    },
                  );
                }),
              );
            },
          ),

          // Date
          Container(
            margin: const EdgeInsets.only(left: 12),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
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

          // Table Header
          _buildTableHeader(fontSize),

          // Content
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: ColorConstant.primary,
                  ),
                );
              }

              if (controller.hasError.value) {
                return Center(
                  child: Text(
                    "Failed to load vegetable data",
                    style: TextStyle(
                      fontSize: fontSize,
                      color: Colors.grey,
                    ),
                  ),
                );
              }

              final list = controller.vegetableList;

              if (list.isEmpty) {
                return Center(
                  child: Text(
                    "No vegetable data found",
                    style: TextStyle(
                      fontSize: fontSize,
                      color: Colors.grey,
                    ),
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemCount: list.length,
                itemBuilder: (_, index) {
                  final item = list[index];

                  Icon statusIcon;
                  if (item.status == Status.UP) {
                    statusIcon = const Icon(Icons.arrow_upward, color: ColorConstant.primary, size: 20);
                  } else if (item.status == Status.DOWN) {
                    statusIcon = const Icon(Icons.arrow_downward, color: ColorConstant.danger, size: 20);
                  } else {
                    statusIcon = const Icon(Icons.remove_circle, color: Colors.grey, size: 20);
                  }

                  return InkWell(
                    onTap: () {
                      controller.selectRow(index);
                      Navigator.pushNamed(
                        context,
                        MerchandisePriceRoute.goldHistory, // Keep original logic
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
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Text(vegetableDisplayNames[item.name] ?? item.name, style: TextStyle(fontSize: fontSize, color: Colors.black))),
                          Expanded(child: Text(item.unit, style: TextStyle(fontSize: fontSize, color: Colors.black), textAlign: TextAlign.center)),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(item.buyPrice.toStringAsFixed(2), style: TextStyle(fontSize: fontSize, color: Colors.black)),
                                const SizedBox(width: 4),
                                statusIcon,
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(item.sellPrice.toStringAsFixed(2), style: TextStyle(fontSize: fontSize, color: Colors.black)),
                                const SizedBox(width: 4),
                                statusIcon,
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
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
          Expanded(child: Text("VEGETABLE", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black))),
          Expanded(child: Text("UNIT", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black), textAlign: TextAlign.center)),
          Expanded(child: Text("BUY", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black), textAlign: TextAlign.center)),
          Expanded(child: Text("SELL", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black), textAlign: TextAlign.center)),
        ],
      ),
    );
  }
}