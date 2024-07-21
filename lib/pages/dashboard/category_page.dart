import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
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
      builder: (controller) => Center(
        child: GridView.count(
            padding: const EdgeInsets.all(10),
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              for (int i = 0; i < controller.marketList.length; i++)
                InkResponse(
                  onTap: () {
                    switch (controller.marketList[i].name) {
                      case "Vegetable":
                        break;
                      case "Currency":
                        Navigator.pushNamed(
                            context, MerchandisePriceRoute.currencyListing,
                            arguments: controller.marketList[i].id);
                        break;
                      case "Gold Price":
                        break;
                      case "Diseal And Petrol Price":
                        break;
                    }
                  },
                  child: Card(
                    child: Container(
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
                                controller.marketList[i].name.length > 15
                                    ? controller.marketList[i].name
                                        .substring(0, 15)
                                    : controller.marketList[i].name,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ),
                              if (controller.marketList[i].name.length > 15)
                                Text(
                                  controller.marketList[i].name.substring(
                                      15, controller.marketList[i].name.length),
                                  softWrap: true,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                              if (controller.marketList[i].name.length < 15)
                                const SizedBox(
                                  height: 20,
                                ),
                              CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  CategoryConstant.categoryIcons[i],
                                  size: 40,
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
                  ),
                ),
            ]),
      ),
    );
  }
}
