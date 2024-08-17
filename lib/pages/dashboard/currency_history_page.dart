import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/currency_controller.dart';

class CurrencyHistoryPage extends StatelessWidget {
  const CurrencyHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String itemId = ModalRoute.of(context)!.settings.arguments as String;
    final CurrencyController currencyController = Get.put(CurrencyController());
    return Text("HI");
  }
}
