import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/common/widgets/custom_data_table.dart';
import 'package:myanmarmarketprice/common/widgets/custom_loading.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

import '../../../controllers/vegetable_controller.dart';

class VegetableHistoryPage extends StatefulWidget {
  const VegetableHistoryPage({super.key});

  @override
  State<VegetableHistoryPage> createState() => _VegetableHistoryPageState();
}

class _VegetableHistoryPageState extends State<VegetableHistoryPage> {
  final scrollController = ScrollController();
  Timer? debounce;
  @override
  void initState() {
    scrollController.addListener(onScroll);
    super.initState();
  }

  void onScroll() async {
    // Check if the scroll has reached the end

    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      if (debounce?.isActive ?? false) debounce?.cancel();
      final vegetableController = Get.find<VegetableController>();
      vegetableController.setLoading(true); // starts Loading
      debounce = Timer(const Duration(milliseconds: 500), () async {
        vegetableController.setEndDate(vegetableController.startDate.value);
        vegetableController.setStartDate(DateFormation()
            .convertDateToYYYYMMDDString(DateFormation()
                .generateSpecifiedDaysBefore(vegetableController
                    .startDate.value))); // 5 days before now()

        await vegetableController.summaryOfAItemPrice(
          vegetableController.itemId.value,
          vegetableController.locationId.value,
          "${vegetableController.startDate.value} 00:00:00", // 5 days before now()
          "${vegetableController.endDate.value} 24:00:00",
        );
        vegetableController.setLoading(false); // end Loading
      });
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Map arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    final VegetableController vegetableController =
        Get.put(VegetableController());
    return Scaffold(
      appBar: AppBar(),
      body: GetBuilder<VegetableController>(
        init: vegetableController,
        initState: (state) async {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            state.controller?.vegetablePriceHistoryList.value = [];
            state.controller?.setStartDate(DateFormation()
                .convertDateToYYYYMMDDString(DateFormation()
                    .generateSpecifiedDaysBefore(
                        DateTime.now().toString()))); // 5 days before now()
            state.controller?.setEndDate(
                DateFormation().convertDateToYYYYMMDDString(DateTime.now()));
            state.controller?.setItemId(arguments["itemId"]);
            state.controller?.setLocationId(arguments["locationId"]);
            await state.controller?.summaryOfAItemPrice(
              state.controller!.itemId.value,
              state.controller!.locationId.value,
              "${state.controller!.startDate.value} 00:00:00", // 5 days before now()
              "${state.controller!.endDate.value} 24:00:00",
            );
          });
        },
        builder: (controller) {
          return Obx(
            () => Stack(
              children: [
                ListView.builder(
                  controller: scrollController,
                  itemCount:
                      vegetableController.vegetablePriceHistoryList.length,
                  itemBuilder: (context, j) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        elevation: 2,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Chip(
                              color: const MaterialStatePropertyAll(
                                  Colors.white70),
                              label: Row(
                                children: [
                                  CircleAvatar(
                                    minRadius: 25,
                                    backgroundColor:
                                        ColorConstant.primary.withOpacity(0.5),
                                    child: Text(
                                      vegetableController
                                          .vegetablePriceHistoryList[j].name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    DateFormation().convertDateToYYYYMMDDString(
                                      vegetableController
                                          .vegetablePriceHistoryList[j].date,
                                    ),
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ),
                            CustomDataTable(
                              headers: CategoryConstant.vegetableHistoryHeader,
                              items: vegetableController
                                  .vegetablePriceHistoryList[j].priceHistory,
                              unit: vegetableController
                                  .vegetablePriceHistoryList[j].unit,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                if (controller.isLoading.value)
                  Positioned(
                      left: context.screenWidth * 0.42,
                      bottom: 0,
                      child: const CustomLoading())
              ],
            ),
          );
        },
      ),
    );
  }
}
