import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

import '../../controllers/category_controller.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CategoryController categoryController = Get.put(CategoryController());
    return GetBuilder<CategoryController>(
      init: categoryController,
      builder: (controller) => Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var market in controller.marketList)
            Container(
              constraints: const BoxConstraints(minHeight: 80),
              decoration: BoxDecoration(
                  color: ColorConstant.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    market.name,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.attach_money,
                      size: 30,
                      color: ColorConstant.primary.withOpacity(0.8),
                    ),
                  )
                ],
              ),
            ),
        ]),
      ),
    );
  }
}
