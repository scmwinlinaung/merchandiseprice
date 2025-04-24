import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/widgets/empty_image.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/location.dart';
import 'package:scrollable_table_view/scrollable_table_view.dart';

import '../../../common/routes/route_names.dart';
import '../../../constants/ad_helper.dart';
import '../../../controllers/vegetable_controller.dart';

class VegetableListPage extends StatefulWidget {
  const VegetableListPage({super.key});

  @override
  State<VegetableListPage> createState() => _VegetableListPageState();
}

class _VegetableListPageState extends State<VegetableListPage> {
  BannerAd? _bannerAd;

  @override
  void initState() {
    _loadBannerAd();
    super.initState();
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

    final VegetableController controller = Get.put(VegetableController());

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
          GetBuilder<VegetableController>(
            init: controller,
            initState: (state) async {
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                await state.controller?.retrieveLocation();
                await state.controller?.retrieveVegetable(marketId, state.controller!.locationId.value);
              });
            },
            builder: (ctrl) {
              return Obx(() {
                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: DropdownButtonFormField<Location>(
                    value: ctrl.locationList.firstWhereOrNull((l) => l.id == ctrl.locationId.value),
                    items: ctrl.locationList.map((location) {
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
                      if (val != null) {
                        ctrl.setLocationId(val.id);
                        ctrl.retrieveVegetable(marketId, val.id);
                      }
                    },
                  ),
                );
              });
            },
          ),
          Expanded(
            child: Obx(() {
              final list = controller.vegetableList;
              var i = 0;

              if (list.isNotEmpty) {
                return ScrollableTableView(
                  headerBackgroundColor: Colors.grey.withOpacity(0.7),
                  headers: CategoryConstant.goldHeader.map((label) {
                    final widget = TableViewHeader(
                      width: context.screenWidth * CategoryConstant.goldHeaderWidth[i],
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
                    for (var j = 0; j < list.length; j++)
                      TableViewRow(
                        onTap: () {
                          controller.selectRow(j);
                          Navigator.pushNamed(
                            context,
                            MerchandisePriceRoute.goldHistory,
                            arguments: {
                              "itemId": list[j].id,
                              "locationId": list[j].locationId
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
                              list[j].name,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: textScaler.scale(
                                        Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14),
                                  ),
                            ),
                          ),
                          TableViewCell(
                            child: Text(
                              list[j].unit,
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
                                  list[j].buyPrice.toString(),
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        fontSize: textScaler.scale(
                                            Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14),
                                      ),
                                ),
                                list[j].status == Status.UP
                                    ? const Icon(Icons.arrow_upward, color: ColorConstant.primary, size: 25)
                                    : list[j].status == Status.DOWN
                                        ? const Icon(Icons.arrow_downward, color: ColorConstant.danger, size: 25)
                                        : const Icon(Icons.remove_circle, color: Colors.grey, size: 25),
                              ],
                            ),
                          ),
                          TableViewCell(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  list[j].sellPrice.toString(),
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        fontSize: textScaler.scale(
                                            Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14),
                                      ),
                                ),
                                list[j].status == Status.UP
                                    ? const Icon(Icons.arrow_upward, color: ColorConstant.primary, size: 25)
                                    : list[j].status == Status.DOWN
                                        ? const Icon(Icons.arrow_downward, color: ColorConstant.danger, size: 25)
                                        : const Icon(Icons.remove_circle, color: Colors.grey, size: 25),
                              ],
                            ),
                          )
                        ],
                      ),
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
