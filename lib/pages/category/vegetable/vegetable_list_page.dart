import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/widgets/empty_image.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:scrollable_table_view/scrollable_table_view.dart';

import '../../../common/routes/route_names.dart';
import '../../../controllers/vegetable_controller.dart';

class VegetableListPage extends StatelessWidget {
  const VegetableListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String marketId =
        ModalRoute.of(context)!.settings.arguments as String;

    final VegetableController goldController = Get.put(VegetableController());
    return Scaffold(
        appBar: AppBar(),
        body: GetBuilder<VegetableController>(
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
                      // paginationController: paginationController,
                      headers: CategoryConstant.goldHeader.map((label) {
                        var widget = TableViewHeader(
                          width: context.screenWidth *
                              CategoryConstant.goldHeaderWidth[i],
                          textStyle: const TextStyle(
                              color: Colors.white, fontSize: 18),
                          label: label,
                        );
                        i++;
                        return widget;
                      }).toList(),
                      headerHeight: context.screenHeight * 0.06,
                      rows: [
                        if (goldController.vegetableList.isNotEmpty)
                          for (var j = 0;
                              j < goldController.vegetableList.length;
                              j++) ...[
                            TableViewRow(
                                onTap: () {
                                  controller.selectRow(j);
                                  Navigator.pushNamed(context,
                                      MerchandisePriceRoute.goldHistory,
                                      arguments: {
                                        "itemId":
                                            goldController.vegetableList[j].id,
                                        "locationId": goldController
                                            .vegetableList[j].locationId
                                      });
                                },
                                backgroundColor:
                                    j == controller.selectedRowIndex.value
                                        ? ColorConstant.primary.withOpacity(0.2)
                                        : Colors.transparent,
                                height: context.screenHeight / 16,
                                cells: [
                                  TableViewCell(
                                    child: Text(
                                        goldController.vegetableList[j].name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium),
                                  ),
                                  TableViewCell(
                                    child: Text(
                                        goldController.vegetableList[j].unit,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium),
                                  ),
                                  TableViewCell(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                            goldController
                                                .vegetableList[j].buyPrice
                                                .toString(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium),
                                        goldController
                                                    .vegetableList[j].status ==
                                                Status.UP
                                            ? const Icon(
                                                Icons.arrow_upward,
                                                color: ColorConstant.primary,
                                                size: 25,
                                              )
                                            : const Icon(Icons.arrow_downward,
                                                color: ColorConstant.danger,
                                                size: 25)
                                      ],
                                    ),
                                  ),
                                  TableViewCell(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                            goldController
                                                .vegetableList[j].sellPrice
                                                .toString(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium),
                                        goldController
                                                    .vegetableList[j].status ==
                                                Status.UP
                                            ? const Icon(
                                                Icons.arrow_upward,
                                                color: ColorConstant.primary,
                                                size: 25,
                                              )
                                            : const Icon(Icons.arrow_downward,
                                                color: ColorConstant.danger,
                                                size: 25)
                                      ],
                                    ),
                                  )
                                ]),
                          ],
                      ]);
                } else {
                  return const EmptyImage();
                }
              });
            }));
  }
}
