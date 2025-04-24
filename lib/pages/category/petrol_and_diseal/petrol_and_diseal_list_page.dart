import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/widgets/empty_image.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:scrollable_table_view/scrollable_table_view.dart';
import '../../../common/routes/route_names.dart';
import '../../../constants/ad_helper.dart';
import '../../../controllers/petrol_and_diseal_controller.dart';
// ... all existing imports
import 'package:myanmarmarketprice/models/location.dart';

class PetrolAndDisealListPage extends StatefulWidget {
  const PetrolAndDisealListPage({super.key});

  @override
  State<PetrolAndDisealListPage> createState() => _PetrolAndDisealListPageState();
}

class _PetrolAndDisealListPageState extends State<PetrolAndDisealListPage> {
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
        onAdLoaded: (_) {
          setState(() {});
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
        },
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
    final textScaler = MediaQuery.textScalerOf(context);
    final String marketId = ModalRoute.of(context)!.settings.arguments as String;

    final PetrolAndDisealController controller = Get.put(PetrolAndDisealController());

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          if (_bannerAd != null)
            SizedBox(
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
          GetBuilder<PetrolAndDisealController>(
            init: controller,
            initState: (state) async {
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                await state.controller?.retrieveLocation();
                await state.controller?.retrievePetrolAndDiseal(marketId, state.controller!.locationId.value);
              });
            },
            builder: (controller) {
              return Padding(
                padding: const EdgeInsets.all(12.0),
                child: Obx(() {
                  return DropdownButtonFormField<Location>(
                    value: controller.locationList.firstWhereOrNull((l) => l.id == controller.locationId.value),
                    items: controller.locationList.map((location) {
                      return DropdownMenuItem(
                        value: location,
                        child: Text(location.state),
                      );
                    }).toList(),
                    decoration: const InputDecoration(
                      labelText: 'Select Location',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) {
                      controller.setLocationId(val?.id ?? '');
                    },
                  );
                }),
              );
            },
          ),
          Expanded(
            child: Obx(() {
              final filteredList = controller.petrolAndDisealList
                  .where((e) => controller.locationId.value.isEmpty || e.locationId == controller.locationId.value)
                  .toList();

              if (filteredList.isNotEmpty) {
                var i = 0;
                return ScrollableTableView(
                  headerBackgroundColor: Colors.grey.withOpacity(0.7),
                  headers: CategoryConstant.petrolAndDisealHeader.map((label) {
                    final widget = TableViewHeader(
                      width: context.screenWidth * CategoryConstant.petrolAndDisealHeaderWidth[i],
                      textStyle: TextStyle(
                        color: Colors.white,
                        fontSize: textScaler.scale(18),
                      ),
                      label: label,
                    );
                    i++;
                    return widget;
                  }).toList(),
                  headerHeight: context.screenHeight * 0.06,
                  rows: [
                    for (var j = 0; j < filteredList.length; j++) ...[
                      TableViewRow(
                        onTap: () {
                          controller.selectRow(j);
                          Navigator.pushNamed(
                            context,
                            MerchandisePriceRoute.petrolAndDisealHistory,
                            arguments: {
                              "itemId": filteredList[j].id,
                              "locationId": filteredList[j].locationId,
                            },
                          );
                        },
                        backgroundColor: j == controller.selectedRowIndex.value
                            ? ColorConstant.primary.withOpacity(0.2)
                            : Colors.transparent,
                        height: context.screenHeight / 16,
                        cells: [
                          TableViewCell(
                            child: Text(
                              filteredList[j].name,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: textScaler.scale(
                                        Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14),
                                  ),
                            ),
                          ),
                          TableViewCell(
                            child: Text(
                              filteredList[j].unit,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: textScaler.scale(
                                        Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14),
                                  ),
                            ),
                          ),
                          TableViewCell(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  filteredList[j].buyPrice.toString(),
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        fontSize: textScaler.scale(
                                            Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14),
                                      ),
                                ),
                                filteredList[j].status == Status.UP
                                    ? const Icon(Icons.arrow_upward,
                                        color: ColorConstant.primary, size: 25)
                                    : filteredList[j].status == Status.DOWN
                                        ? const Icon(Icons.arrow_downward,
                                            color: ColorConstant.danger, size: 25)
                                        : const Icon(Icons.remove_circle,
                                            color: Colors.grey, size: 25),
                              ],
                            ),
                          ),
                          TableViewCell(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  filteredList[j].sellPrice.toString(),
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        fontSize: textScaler.scale(
                                            Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14),
                                      ),
                                ),
                                filteredList[j].status == Status.UP
                                    ? const Icon(Icons.arrow_upward,
                                        color: ColorConstant.primary, size: 25)
                                    : filteredList[j].status == Status.DOWN
                                        ? const Icon(Icons.arrow_downward,
                                            color: ColorConstant.danger, size: 25)
                                        : const Icon(Icons.remove_circle,
                                            color: Colors.grey, size: 25),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                );
              } else {
                return const EmptyImage();
              }
            }),
          ),
        ],
      ),
    );
  }
}
