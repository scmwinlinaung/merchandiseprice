import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/controllers/currency_controller.dart';
import 'package:scrollable_table_view/scrollable_table_view.dart';

class CurrencyListPage extends StatelessWidget {
  const CurrencyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String marketId =
        ModalRoute.of(context)!.settings.arguments as String;

    final CurrencyController currencyController = Get.put(CurrencyController());
    return Scaffold(
        appBar: AppBar(),
        body: GetBuilder<CurrencyController>(
            init: currencyController,
            initState: (state) async {
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                await state.controller?.retrieveCurrency(marketId);
              });
            },
            builder: (controller) {
              return ScrollableTableView(
                  headerBackgroundColor: Colors.grey,

                  // paginationController: paginationController,
                  headers: CategoryConstant.currencyHeader.map((label) {
                    return TableViewHeader(
                      width: context.screenWidth / 4,
                      textStyle:
                          const TextStyle(color: Colors.white, fontSize: 18),
                      label: label,
                    );
                  }).toList(),
                  headerHeight: context.screenHeight * 0.05,
                  rows: [
                    for (var currency in controller.currencyList) ...[
                      TableViewRow(height: context.screenHeight / 16, cells: [
                        TableViewCell(
                          child: Text(currency.name),
                        ),
                        TableViewCell(
                          child: Text(currency.unit),
                        ),
                        TableViewCell(
                          child: Text(currency.buyPrice.toString()),
                        ),
                        TableViewCell(
                          child: Text(currency.sellPrice.toString()),
                        ),
                      ])
                    ]
                  ]);
            }));
  }
}
