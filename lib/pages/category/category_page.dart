import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:myanmarmarketprice/constants/ad_helper.dart';
import 'package:myanmarmarketprice/constants/app_constant.dart';
import 'package:myanmarmarketprice/pages/category/widgets/category_item.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart'; // Import url_launcher

import '../../controllers/category_controller.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  BannerAd? _topBanner;
  BannerAd? _bottomBanner;
  bool _isBottomBannerLoaded = false;

  @override
  void initState() {
    super.initState();

    // Only load ads on supported platforms (Android and iOS)
    if (AdHelper.isSupportedPlatform) {
      final banner1Id = AdHelper.banner1Id;
      final banner3Id = AdHelper.banner3Id;

      if (banner1Id != null) {
        _topBanner = BannerAd(
          adUnitId: banner1Id,
          size: AdSize.banner,
          request: const AdRequest(),
          listener: const BannerAdListener(),
        )..load();
      }

      if (banner3Id != null) {
        _bottomBanner = BannerAd(
          adUnitId: banner3Id,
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
    }
  }

  Future<void> _rateApp() async {
    try {
      // Opens the Play Store listing page for the current package.
      await InAppReview.instance.openStoreListing();
    } catch (_) {
      final url = Uri.parse(AppConstant.playStoreUrl);
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        Get.snackbar(
          'Error',
          'Could not open the Play Store',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }

  Future<void> _shareApp() async {
    try {
      await SharePlus.instance.share(
        ShareParams(
          title: AppConstant.appName,
          text: AppConstant.appShareText,
        ),
      );
    } catch (_) {
      Get.snackbar(
        'Error',
        'Could not open the share sheet',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void dispose() {
    _topBanner?.dispose();
    _bottomBanner?.dispose();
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
                    if (_isBottomBannerLoaded && _bottomBanner != null)
                      SizedBox(
                        width: _bottomBanner!.size.width.toDouble(),
                        height: _bottomBanner!.size.height.toDouble(),
                        child: AdWidget(ad: _bottomBanner!)
                            .animate()
                            .fadeIn(duration: 600.ms)
                            .slideY(begin: 0.3),
                      ),
                    // Rate, Share and Privacy Policy buttons
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: _rateApp,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.star_rate_outlined, color: Colors.blue),
                          SizedBox(width: 8),
                          Text(
                            'Rate App',
                            style: TextStyle(
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: _shareApp,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.share_outlined, color: Colors.blue),
                          SizedBox(width: 8),
                          Text(
                            'Share App',
                            style: TextStyle(
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        final url = Uri.parse(AppConstant.privacyPolicyUrl);
                          if (!await launchUrl(
                                    url,
                                    mode: LaunchMode.externalApplication,
                                  )) {
                          Get.snackbar(
                            'Error',
                            'Could not open Privacy Policy',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      },
                      child:const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.privacy_tip, color: Colors.blue),
                          SizedBox(width: 8),
                           Text(
                            'Privacy Policy',
                            style: TextStyle(
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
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