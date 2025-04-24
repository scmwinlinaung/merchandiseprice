import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../controllers/converter_controller.dart';
import '../../constants/ad_helper.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final ConverterController controller = Get.put(ConverterController());
  final TextEditingController amountController = TextEditingController(text: '1');

  String? fromItemName;
  String? toCurrencyItemName;
  String? toGoldItemName;
  String errorMessage = '';

  late final BannerAd _topBanner;
  late final BannerAd _bottomBanner;
  bool _isTopBannerLoaded = false;
  bool _isBottomBannerLoaded = false;

  @override
  void initState() {
    super.initState();
    controller.retrieveItems("", "").then((_) {
      setState(() {
        fromItemName = controller.currencyItems.firstOrNull?.name;
        toCurrencyItemName = controller.currencyItems.lastOrNull?.name;
        if (controller.goldItems.isNotEmpty) {
          toGoldItemName = controller.goldItems.first.name;
        }
      });
    });

    _topBanner = BannerAd(
      adUnitId: AdHelper.banner1Id,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => setState(() => _isTopBannerLoaded = true),
        onAdFailedToLoad: (_, __) => setState(() => _isTopBannerLoaded = false),
      ),
    )..load();

    _bottomBanner = BannerAd(
      adUnitId: AdHelper.banner3Id,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => setState(() => _isBottomBannerLoaded = true),
        onAdFailedToLoad: (_, __) => setState(() => _isBottomBannerLoaded = false),
      ),
    )..load();
  }

  @override
  void dispose() {
    amountController.dispose();
    _topBanner.dispose();
    _bottomBanner.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
final width = MediaQuery.of(context).size.width;
  final height = MediaQuery.of(context).size.height;
  final spacing = SizedBox(height: width * 0.05);
  final textScaler = MediaQuery.textScalerOf(context);

  final double dropdownFontSize = textScaler.scale(width * 0.045);
  final double inputFontSize = textScaler.scale(width * 0.045);
  final double resultFontSize = textScaler.scale(width * 0.055);
  final double errorFontSize = textScaler.scale(width * 0.04);
  
    return Scaffold(
      body: Obx(() {
        if (controller.items.isEmpty ||
            fromItemName == null ||
            toCurrencyItemName == null ||
            (controller.goldItems.isNotEmpty && toGoldItemName == null)) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          children: [
            if (_isTopBannerLoaded)
              SizedBox(
                width: _topBanner.size.width.toDouble(),
                height: _topBanner.size.height.toDouble(),
                child: AdWidget(ad: _topBanner)
                    .animate()
                    .fadeIn(duration: 600.ms)
                    .slideY(begin: -0.3),
              ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.28,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (errorMessage.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text(
                          errorMessage,
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: errorFontSize,
                          ),
                        ),
                      ),

                    _buildConverterCard(
                      label: "From",
                      currency: fromItemName!,
                      onCurrencyChanged: (val) => setState(() => fromItemName = val),
                      controller: amountController,
                      color: Colors.greenAccent.shade100,
                      items: controller.currencyItems.map((e) => e.name).toList(),
                      dropdownFontSize: dropdownFontSize,
                      inputFontSize: inputFontSize,
                      resultFontSize: resultFontSize,
                    ).animate().slideX(begin: -1).fadeIn(),

                    spacing,

                    _buildConverterCard(
                      label: "To Currency",
                      currency: toCurrencyItemName!,
                      onCurrencyChanged: (val) => setState(() => toCurrencyItemName = val),
                      value: _convertToItem(fromItemName!, toCurrencyItemName!),
                      color: Colors.blue.shade100,
                      items: controller.currencyItems.map((e) => e.name).toList(),
                      dropdownFontSize: dropdownFontSize,
                      resultFontSize: resultFontSize,
                    ).animate().slideX(begin: 1).fadeIn(),

                    spacing,

                    if (controller.goldItems.isNotEmpty && toGoldItemName != null)
                      _buildConverterCard(
                        label: "To Gold",
                        currency: toGoldItemName!,
                        onCurrencyChanged: (val) => setState(() => toGoldItemName = val),
                        value: _convertToItem(fromItemName!, toGoldItemName!),
                        color: Colors.amber.shade100,
                        items: controller.goldItems.map((e) => e.name).toList(),
                        dropdownFontSize: dropdownFontSize,
                        resultFontSize: resultFontSize,
                      ).animate(delay: 300.ms).slideX(begin: -1).fadeIn(),
                  ],
                ),
              ),
            ),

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
        );
      }),
    );
  }

  Widget _buildConverterCard({
    required String label,
    required String currency,
    required Function(String) onCurrencyChanged,
    required List<String> items,
    Color? color,
    TextEditingController? controller,
    String? value,
    double dropdownFontSize = 16,
    double inputFontSize = 16,
    double resultFontSize = 22,
  }) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: color ?? Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            DropdownButton<String>(
              value: currency,
              onChanged: (val) => onCurrencyChanged(val!),
              underline: const SizedBox(),
              style: TextStyle(
                fontSize: dropdownFontSize,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              items: items
                  .map((c) => DropdownMenuItem(
                        value: c,
                        child: Text(c, style: TextStyle(fontSize: dropdownFontSize)),
                      ))
                  .toList(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: controller != null
                  ? TextField(
                      controller: controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*\$')),
                      ],
                      decoration: InputDecoration(
                        labelText: "Enter amount",
                        labelStyle: TextStyle(fontSize: inputFontSize * 0.9),
                        border: const OutlineInputBorder(),
                      ),
                      style: TextStyle(fontSize: inputFontSize),
                      onChanged: (val) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (mounted) {
                            setState(() => errorMessage = '');
                          }
                        });
                      },
                    )
                  : Text(
                      value ?? "0.00",
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        fontSize: resultFontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  String _convertToItem(String fromName, String toName) {
    if (amountController.text.trim().isEmpty) return "0.00";

    final input = double.tryParse(amountController.text.replaceAll(',', ''));
    if (input == null || input <= 0) {
      setState(() => errorMessage = 'Please enter a valid amount greater than 0');
      return "0.00";
    }

    final from = controller.getItemByName(fromName);
    final to = controller.getItemByName(toName);

    if (from == null || to == null || to.sellPrice == 0) return "0.00";

    double result;

    if (from.name.toUpperCase() == "MMK") {
      result = input / to.sellPrice;
    } else if (to.name.toUpperCase() == "MMK") {
      result = input * from.sellPrice;
    } else {
      result = (input * from.sellPrice) / to.sellPrice;
    }

    return result.toStringAsFixed(2);
  }
} 
