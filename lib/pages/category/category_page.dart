import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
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
      builder: (controller) {
        if (controller.categoryList.isEmpty) {
          return const Center(child: EmptyImage());
        }

        List<Widget> categoryRows = [];
        for (int i = 0; i < controller.categoryList.length; i += 2) {
          final first = CategoryItem(
            name: controller.categoryList[i].name,
            id: controller.categoryList[i].id,
            index: i,
          ).animate(delay: (i * 100).ms).slideX(begin: -1).fadeIn();

          final second = (i + 1 < controller.categoryList.length)
              ? CategoryItem(
                  name: controller.categoryList[i + 1].name,
                  id: controller.categoryList[i + 1].id,
                  index: i + 1,
                ).animate(delay: (i * 100).ms).slideX(begin: 1).fadeIn()
              : const SizedBox.shrink();

          categoryRows.add(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [first, const SizedBox(width: 10), second],
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: categoryRows,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}