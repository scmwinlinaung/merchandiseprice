import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/common/widgets/custom_data_table.dart';
import 'package:myanmarmarketprice/common/widgets/custom_loading.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

import '../../../controllers/gold_controller.dart';

class GoldHistoryPage extends StatefulWidget {
  const GoldHistoryPage({super.key});

  @override
  State<GoldHistoryPage> createState() => _GoldHistoryPageState();
}

class _GoldHistoryPageState extends State<GoldHistoryPage> {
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
      final goldController = Get.find<GoldController>();
      goldController.setLoading(true); // starts Loading
      debounce = Timer(const Duration(milliseconds: 500), () async {
        goldController.setEndDate(goldController.startDate.value);
        goldController.setStartDate(DateFormation().convertDateToYYYYMMDDString(
            DateFormation().generateSpecifiedDaysBefore(
                goldController.startDate.value))); // 5 days before now()

        await goldController.summaryOfAItemPrice(
          goldController.itemId.value,
          goldController.locationId.value,
          "${goldController.startDate.value} 00:00:00", // 5 days before now()
          "${goldController.endDate.value} 24:00:00",
        );
        goldController.setLoading(false); // end Loading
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
    final GoldController goldController = Get.put(GoldController());
    return Scaffold(
      appBar: AppBar(),
      body: GetBuilder<GoldController>(
        init: goldController,
        initState: (state) async {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            state.controller?.goldPriceHistoryList.value = [];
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
                  itemCount: goldController.goldPriceHistoryList.length,
                  itemBuilder: (context, j) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: context.screenHeight * 0.01),
                      child: Card(
                        elevation: 2,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            // Updated Chip with flexible text handling
                            Chip(
                              color: const MaterialStatePropertyAll(
                                  Colors.white70),
                              label: Row(
                                children: [
                                  CircleAvatar(
                                    minRadius: context.screenWidth * 0.08,
                                    backgroundColor:
                                        ColorConstant.primary.withOpacity(0.5),
                                    child: Text(
                                      goldController
                                          .goldPriceHistoryList[j].name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge!
                                          .copyWith(
                                            fontSize: context.textScaleFactor * 18,
                                          ),
                                    ),
                                  ),
                                  SizedBox(width: context.screenWidth * 0.03),
                                  Flexible(
                                    child: Text(
                                      DateFormation().convertDateToYYYYMMDDString(
                                        goldController
                                            .goldPriceHistoryList[j].date,
                                      ),
                                      overflow: TextOverflow.ellipsis, // Prevent overflow
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            fontSize: context.textScaleFactor * 16,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            CustomDataTable(
                              headers: CategoryConstant.goldHistoryHeader,
                              items: goldController
                                  .goldPriceHistoryList[j].priceHistory,
                              unit: goldController.goldPriceHistoryList[j].unit,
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
                      bottom: context.screenHeight * 0.02,
                      child: const CustomLoading())
              ],
            ),
          );
        },
      ),
    );
  }
}
