import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart'; // <-- Added
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/widgets/empty_image.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/models/item.dart';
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
    final String marketId =
        ModalRoute.of(context)!.settings.arguments as String;

    final VegetableController goldController = Get.put(VegetableController());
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
          Expanded(
            child: GetBuilder<VegetableController>(
              init: goldController,
              initState: (state) async {
                WidgetsBinding.instance.addPostFrameCallback((_) async {
                  state.controller?.selectRow(-1);
                  await state.controller?.retrieveVegetable(marketId);
                });
              },
              builder: (controller) {
                return Obx(() {
                  var i = 0;
                  if (controller.vegetableList.isNotEmpty) {
                    return ScrollableTableView(
                      headerBackgroundColor: Colors.grey.withOpacity(0.7),
                      headers: CategoryConstant.goldHeader.map((label) {
                        var widget = TableViewHeader(
                          width: context.screenWidth *
                              CategoryConstant.goldHeaderWidth[i],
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
                        for (var j = 0; j < goldController.vegetableList.length; j++)
                          TableViewRow(
                            onTap: () {
                              controller.selectRow(j);
                              Navigator.pushNamed(
                                context,
                                MerchandisePriceRoute.goldHistory,
                                arguments: {
                                  "itemId": goldController.vegetableList[j].id,
                                  "locationId":
                                      goldController.vegetableList[j].locationId
                                },
                              );
                            },
                            backgroundColor: j ==
                                    controller.selectedRowIndex.value
                                ? ColorConstant.primary.withOpacity(0.2)
                                : Colors.transparent,
                            height: context.screenHeight / 16,
                            cells: [
                              TableViewCell(
                                child: Text(
                                  goldController.vegetableList[j].name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontSize: textScaler.scale(
                                          Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.fontSize ??
                                              14,
                                        ),
                                      ),
                                ),
                              ),
                              TableViewCell(
                                child: Text(
                                  goldController.vegetableList[j].unit,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontSize: textScaler.scale(
                                          Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.fontSize ??
                                              14,
                                        ),
                                      ),
                                ),
                              ),
                              TableViewCell(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      goldController.vegetableList[j].buyPrice
                                          .toString(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontSize: textScaler.scale(
                                              Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.fontSize ??
                                                  14,
                                            ),
                                          ),
                                    ),
                                    goldController.vegetableList[j].status ==
                                            Status.UP
                                        ? const Icon(
                                            Icons.arrow_upward,
                                            color: ColorConstant.primary,
                                            size: 25,
                                          )
                                        : goldController.vegetableList[j].status == Status.DOWN
                                            ? const Icon(
                                                Icons.arrow_downward,
                                                color: ColorConstant.danger,
                                                size: 25,
                                              )
                                            : const Icon(
                                                Icons.remove_circle,
                                                color: Colors.grey,
                                                size: 25,
                                              )
                                  ],
                                ),
                              ),
                              TableViewCell(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      goldController.vegetableList[j].sellPrice
                                          .toString(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontSize: textScaler.scale(
                                              Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.fontSize ??
                                                  14,
                                            ),
                                          ),
                                    ),
                                    goldController.vegetableList[j].status ==
                                            Status.UP
                                        ? const Icon(
                                            Icons.arrow_upward,
                                            color: ColorConstant.primary,
                                            size: 25,
                                          )
                                        : goldController.vegetableList[j].status == Status.DOWN
                                            ? const Icon(
                                                Icons.arrow_downward,
                                                color: ColorConstant.danger,
                                                size: 25,
                                              )
                                            : const Icon(
                                                Icons.remove_circle,
                                                color: Colors.grey,
                                                size: 25,
                                              )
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
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
