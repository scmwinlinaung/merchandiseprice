import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import 'package:myanmarmarketprice/common/widgets/custom_data_table.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

import '../../controllers/currency_controller.dart';

class CurrencyHistoryPage extends StatelessWidget {
  const CurrencyHistoryPage({super.key});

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
                state.controller
                    ?.updateNumberOfDays(); // add number of days to filter the item price history
                state.controller?.currencyPriceHistoryList.value =
                    []; // initialize currencyPriceHistoryList with empty
                await state.controller?.summaryOfAItemPrice(
                    arguments["itemId"],
                    arguments["locationId"],
                    DateFormation().convertDateToYYYYMMDDHHMMSSString(
                        DateFormation().generateSpecifiedDaysBefore(
                            state.controller!.numberOfDays.value)),
                    DateFormation()
                        .convertDateToYYYYMMDDHHMMSSString(DateTime.now()));
              });
            },
            builder: (controller) {
              return SingleChildScrollView(
                child: Column(children: [
                  for (var j = 0;
                      j < currencyController.currencyPriceHistoryList.length;
                      j++) ...[
                    Card(
                      elevation: 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Chip(
                              color:
                                  const MaterialStatePropertyAll(Colors.white),
                              label: Row(
                                children: [
                                  CircleAvatar(
                                      minRadius: 25,
                                      backgroundColor: ColorConstant.primary
                                          .withOpacity(0.5),
                                      child: Text(
                                        currencyController
                                            .currencyPriceHistoryList[j].name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge,
                                      )),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    DateFormation().convertDateToYYYYMMDDString(
                                        currencyController
                                            .currencyPriceHistoryList[j].date),
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ],
                              )),
                          CustomDataTable(
                            headers: CategoryConstant.currencyHistoryHeader,
                            items: currencyController
                                .currencyPriceHistoryList[j].priceHistory,
                            unit: currencyController
                                .currencyPriceHistoryList[j].unit,
                          )
                        ],
                      ),
                    )
                  ]
                ]),
              );
            }));
  }
}
