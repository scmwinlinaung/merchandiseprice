import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/constants/category_constant.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

import '../../controllers/category_controller.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CategoryController categoryController = Get.put(CategoryController());
    return GetBuilder<CategoryController>(
      init: categoryController,
      builder: (controller) => GridView.count(
          padding: const EdgeInsets.all(10),
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            for (int i = 0; i < controller.marketList.length; i++)
              Container(
                constraints: const BoxConstraints(minHeight: 80),
                decoration: BoxDecoration(
                    color: ColorConstant.primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(15)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          controller.marketList[i].name,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(
                            CategoryConstant.categoryIcons[i],
                            size: 35,
                            color: ColorConstant.primary.withOpacity(0.8),
                          ),
                        )
                      ],
                    ),
                    const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.grey,
                      size: 30,
                    )
                  ],
                ),
              ),
          ]),
    );
  }
}
