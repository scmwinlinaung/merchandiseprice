import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/common/widgets/converter_textfield.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController kyatController =
      TextEditingController(text: '100000');

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ConverterItem(
            currentVal: "MMK",
            controller: kyatController,
            currencies: ["MMK"],
            function: (val) {}),
        ConverterItem(
            currentVal: "MMK",
            controller: kyatController,
            currencies: ["MMK"],
            function: (val) {}),
        ConverterItem(
            currentVal: "MMK",
            controller: kyatController,
            currencies: ["MMK"],
            function: (val) {}),
      ],
    );
  }
}
