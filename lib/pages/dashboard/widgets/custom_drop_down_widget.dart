import 'package:flutter/material.dart';

import '../../../constants/color_constant.dart';

class CustomDropDownWidget extends StatelessWidget {
  final List<String> menus;
  final String value;
  final Function function;
  final Widget icon;
  const CustomDropDownWidget(
      {super.key,
      required this.menus,
      required this.value,
      required this.function,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      selectedItemBuilder: (BuildContext context) {
        return menus.map<Widget>((String item) {
          return Container(
            padding: const EdgeInsets.all(5),
            color: ColorConstant.primary.withOpacity(0.2),
            width: 150,
            height: 50,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  icon
                ],
              ),
            ),
          );
        }).toList();
      },
      icon: const SizedBox.shrink(),
      borderRadius: BorderRadius.circular(5),
      dropdownColor: ColorConstant.primary.withOpacity(0.8),
      items: menus.map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Center(
            child: Text(value,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ),
        );
      }).toList(),
      style: const TextStyle(
          fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
      value: value,
      onChanged: (_) {},
    );
  }
}
