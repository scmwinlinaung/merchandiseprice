import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/common/widgets/custom_loading.dart';
import 'package:myanmarmarketprice/common/widgets/empty_image.dart';
import 'package:myanmarmarketprice/pages/category/widgets/category_item.dart';
import '../../controllers/category_controller.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    final CategoryController categoryController = Get.put(CategoryController());
    return GetBuilder<CategoryController>(
      init: categoryController,
      builder: (controller) => Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (controller.categoryList.isEmpty) const EmptyImage(),
            for (int i = 0; i < controller.categoryList.length; i += 2)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CategoryItem(
                      name: controller.categoryList[i].name,
                      id: controller.categoryList[i].id,
                      index: i),
                  CategoryItem(
                      name: controller.categoryList[i + 1].name,
                      id: controller.categoryList[i + 1].id,
                      index: i + 1)
                ],
              ),
            if (categoryController.bannerAd != null)
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: SizedBox(
                    width: categoryController.bannerAd!.size.width.toDouble(),
                    height: categoryController.bannerAd!.size.height.toDouble(),
                    child: AdWidget(ad: categoryController.bannerAd!),
                  ),
                ),
              ),
          ]),
    );
  }
}
