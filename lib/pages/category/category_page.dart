import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/constants/ad_helper.dart';
import 'package:myanmarmarketprice/pages/category/widgets/category_item.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../controllers/category_controller.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  late final BannerAd _topBanner;
  late final BannerAd _bottomBanner;
  bool _isBottomBannerLoaded = false;

  @override
  void initState() {
    super.initState();
    _topBanner = BannerAd(
      adUnitId: AdHelper.banner1Id,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: const BannerAdListener(),
    )..load();

    _bottomBanner = BannerAd(
      adUnitId: AdHelper.banner3Id, // Use a different ad unit ID for the bottom banner
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => setState(() => _isBottomBannerLoaded = true),
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          setState(() => _isBottomBannerLoaded = false);
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _topBanner.dispose();
    _bottomBanner.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final CategoryController categoryController = Get.put(CategoryController());

    return GetBuilder<CategoryController>(
      init: categoryController,
      builder: (controller) {
        if (controller.categoryList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Category items
                    ...categoryRows,
                    // Add spacing before the bottom banner
                    const SizedBox(height: 10),
                    // Bottom banner ad
                    if (_isBottomBannerLoaded)
                      SizedBox(
                        width: _bottomBanner.size.width.toDouble(),
                        height: _bottomBanner.size.height.toDouble(),
                        child: AdWidget(ad: _bottomBanner)
                            .animate()
                            .fadeIn(duration: 600.ms)
                            .slideY(begin: 0.3),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}