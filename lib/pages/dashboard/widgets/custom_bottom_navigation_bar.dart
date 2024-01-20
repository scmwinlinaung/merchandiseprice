import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';

import '../../../constants/color_constant.dart';

class CustomBottomNavigationBar extends ConsumerWidget {
  final List<CustomBottomNavigationItem> children;
  final Function(int) onChange;
  final int currentIndex;

  const CustomBottomNavigationBar(
      {super.key,
      this.currentIndex = 0,
      required this.children,
      required this.onChange});

  void changeIndex(int index) {
    onChange(index);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: context.height * 0.08,
      color: const Color(0xffE2E7F2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: children.map((item) {
          var icon = item.icon;
          int index = children.indexOf(item);
          return GestureDetector(
            onTap: () {
              changeIndex(index);
            },
            child: Container(
              width: context.width * 0.06,
              height: context.width * 0.06,
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(25)),
                  color: currentIndex == index
                      ? ColorConstant.primary
                      : Colors.white),
              child: Icon(icon,
                  size: context.width * 0.04,
                  color: currentIndex == index ? Colors.white : Colors.black),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class CustomBottomNavigationItem {
  final IconData icon;
  final String label;
  final Color color;

  CustomBottomNavigationItem(
      {required this.icon, required this.label, required this.color});
}
