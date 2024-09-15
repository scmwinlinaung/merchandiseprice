import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

class ConverterItem extends StatelessWidget {
  final TextEditingController controller;
  final List<String> currencies;
  final Function(String) function;
  final String currentVal;
  const ConverterItem(
      {super.key,
      required this.currentVal,
      required this.controller,
      required this.currencies,
      required this.function});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(0),
            margin: const EdgeInsets.all(0),
            color: ColorConstant.primary.withOpacity(0.2),
            width: context.screenWidth * 0.2,
            height: 68,
            child: Center(
              child: DropdownButton<String>(
                icon: const SizedBox.shrink(),
                dropdownColor: ColorConstant.primary,
                value: currentVal,
                items: currencies.map((currency) {
                  return DropdownMenuItem<String>(
                      value: currency,
                      child: Text(
                        currency,
                        style: const TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold),
                      ));
                }).toList(),
                onChanged: null,
              ),
            ),
          ),
          SizedBox(
            width: context.screenWidth * 0.7,
            height: context.screenHeight * 0.1,
            child: TextField(
              controller: controller,
              keyboardType:
                  const TextInputType.numberWithOptions(signed: false),
              decoration: const InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.zero))),
            ),
          ),
        ],
      ),
    );
  }
}
