import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:scrollable_table_view/scrollable_table_view.dart';

import '../../constants/color_constant.dart';

class CurrencyListPage extends StatelessWidget {
  const CurrencyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ScrollableTableView(
          headerBackgroundColor: Colors.grey,

          // paginationController: paginationController,
          headers: CategoryConstant.currencyHeader.map((label) {
            return TableViewHeader(
              width: context.screenWidth / 4,
              textStyle: const TextStyle(color: Colors.white, fontSize: 18),
              label: label,
            );
          }).toList(),
          rows: []),
    );
  }
}
