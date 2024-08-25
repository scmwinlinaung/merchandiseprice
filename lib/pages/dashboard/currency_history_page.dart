import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/common/widgets/custom_data_table.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

import '../../controllers/currency_controller.dart';

class CurrencyHistoryPage extends StatefulWidget {
  const CurrencyHistoryPage({super.key});

  @override
  State<CurrencyHistoryPage> createState() => _CurrencyHistoryPageState();
}

class _CurrencyHistoryPageState extends State<CurrencyHistoryPage> {
  final scrollController = ScrollController();
  @override
  void initState() {
    scrollController.addListener(onScroll);
    super.initState();
  }

  void onScroll() {
    // Check if the scroll has reached the end
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {}
  }

  @override
  void dispose() {
    scrollController.dispose();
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
            state.controller?.updateNumberOfDays();
            state.controller?.currencyPriceHistoryList.value = [];
            await state.controller?.summaryOfAItemPrice(
              arguments["itemId"],
              arguments["locationId"],
              "${DateFormation().convertDateToYYYYMMDDString(DateFormation().generateSpecifiedDaysBefore(5))} 00:00:00",
              "${DateFormation().convertDateToYYYYMMDDString(DateTime.now())} 24:00:00",
            );
          });
        },
        builder: (controller) {
          return Obx(
            () => ListView.builder(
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
                          label: Row(
                            children: [
                              CircleAvatar(
                                minRadius: 25,
                                backgroundColor:
                                    ColorConstant.primary.withOpacity(0.5),
                                child: Text(
                                  currencyController
                                      .currencyPriceHistoryList[j].name,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                DateFormation().convertDateToYYYYMMDDString(
                                  currencyController
                                      .currencyPriceHistoryList[j].date,
                                ),
                                style: Theme.of(context).textTheme.titleMedium,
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
          );
        },
      ),
    );
  }
}
