import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/common/widgets/custom_data_table.dart';
import 'package:myanmarmarketprice/common/widgets/custom_loading.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

import '../../../controllers/currency_controller.dart';

class CurrencyHistoryPage extends StatefulWidget {
  const CurrencyHistoryPage({super.key});

  @override
  State<CurrencyHistoryPage> createState() => _CurrencyHistoryPageState();
}

class _CurrencyHistoryPageState extends State<CurrencyHistoryPage> {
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
      final currencyController = Get.find<CurrencyController>();
      currencyController.setLoading(true); // starts Loading
      debounce = Timer(const Duration(milliseconds: 500), () async {
        currencyController.setEndDate(currencyController.startDate.value);
        currencyController.setStartDate(DateFormation()
            .convertDateToYYYYMMDDString(DateFormation()
                .generateSpecifiedDaysBefore(currencyController
                    .startDate.value))); // 5 days before now()

        await currencyController.summaryOfAItemPrice(
          currencyController.itemId.value,
          currencyController.locationId.value,
          "${currencyController.startDate.value} 00:00:00", // 5 days before now()
          "${currencyController.endDate.value} 24:00:00",
        );
        currencyController.setLoading(false); // end Loading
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
    final CurrencyController currencyController = Get.put(CurrencyController());
    return Scaffold(
      appBar: AppBar(),
      body: GetBuilder<CurrencyController>(
        init: currencyController,
        initState: (state) async {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            state.controller?.currencyPriceHistoryList.value = [];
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
                  itemCount: currencyController.currencyPriceHistoryList.length,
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
                                      currencyController
                                          .currencyPriceHistoryList[j].name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    DateFormation().convertDateToYYYYMMDDString(
                                      currencyController
                                          .currencyPriceHistoryList[j].date,
                                    ),
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ),
                            CustomDataTable(
                              headers: CategoryConstant.currencyHistoryHeader,
                              items: currencyController
                                  .currencyPriceHistoryList[j].priceHistory,
                              unit: currencyController
                                  .currencyPriceHistoryList[j].unit,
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
