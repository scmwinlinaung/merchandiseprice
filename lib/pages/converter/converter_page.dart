import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/common/utils/currency_flag.dart';

import '../../controllers/converter_controller.dart';
import '../../constants/ad_helper.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final ConverterController controller = Get.put(ConverterController());
  final TextEditingController fromAmountController = TextEditingController(text: '1');
  final TextEditingController toCurrencyAmountController = TextEditingController(text: '0.00');

  String? fromItemName;
  String? toCurrencyItemName;
  String? toGoldItemName;
  String errorMessage = '';

  final RxString _conversionType = 'buy'.obs;

  BannerAd? _topBanner;
  BannerAd? _bottomBanner;
  bool _isTopBannerLoaded = false;
  bool _isBottomBannerLoaded = false;

  bool _isFromFieldEditing = true;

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
        _updateToCurrencyField();
      });
    });

    // Only load ads on supported platforms (Android and iOS)
    if (AdHelper.isSupportedPlatform) {
      final banner1Id = AdHelper.banner1Id;
      final banner3Id = AdHelper.banner3Id;

      if (banner1Id != null) {
        _topBanner = BannerAd(
          adUnitId: banner1Id,
          size: AdSize.banner,
          request: const AdRequest(),
          listener: BannerAdListener(
            onAdLoaded: (_) => setState(() => _isTopBannerLoaded = true),
            onAdFailedToLoad: (_, __) => setState(() => _isTopBannerLoaded = false),
          ),
        )..load();
      }

      if (banner3Id != null) {
        _bottomBanner = BannerAd(
          adUnitId: banner3Id,
          size: AdSize.banner,
          request: const AdRequest(),
          listener: BannerAdListener(
            onAdLoaded: (_) => setState(() => _isBottomBannerLoaded = true),
            onAdFailedToLoad: (_, __) => setState(() => _isBottomBannerLoaded = false),
          ),
        )..load();
      }
    }
  }

  @override
  void dispose() {
    fromAmountController.dispose();
    toCurrencyAmountController.dispose();
    _topBanner?.dispose();
    _bottomBanner?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final textScaler = MediaQuery.textScalerOf(context);

    final double dropdownFontSize = textScaler.scale(width * 0.045).clamp(12.0, 18.0);
    final double inputFontSize = textScaler.scale(width * 0.045).clamp(12.0, 18.0);
    final double resultFontSize = textScaler.scale(width * 0.055).clamp(14.0, 24.0);
    final double errorFontSize = textScaler.scale(width * 0.04).clamp(12.0, 18.0);
    final double spacingHeight = height * 0.02;

    if (controller.items.isEmpty || fromItemName == null || toCurrencyItemName == null || (controller.goldItems.isNotEmpty && toGoldItemName == null)) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        if (_isTopBannerLoaded && _topBanner != null)
          SizedBox(
            width: _topBanner!.size.width.toDouble(),
            height: _topBanner!.size.height.toDouble(),
            child: AdWidget(ad: _topBanner!),
          ),

        Obx(() => Padding(
          padding: EdgeInsets.only(left: width * 0.65, top: height * 0.18),
          child: ToggleButtons(
            isSelected: ['buy', 'sell'].map((e) => e == _conversionType.value).toList(),
            onPressed: (index) {
              setState(() {
                _conversionType.value = ['buy', 'sell'][index];
                errorMessage = '';
                _updateToCurrencyField();
              });
            },
            borderRadius: BorderRadius.circular(8),
            selectedColor: Colors.black,
            color: Colors.white,
            fillColor: ColorConstant.light,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                child: Text('Buy', style: TextStyle(fontSize: dropdownFontSize)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                child: Text('Sell', style: TextStyle(fontSize: dropdownFontSize)),
              ),
            ],
          ),
        )),

        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (errorMessage.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: height * 0.01),
                    child: Text(
                      errorMessage,
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: errorFontSize),
                    ),
                  ),

                _buildConverterCard(
                  label: "From",
                  currency: fromItemName!,
                  onCurrencyChanged: (val) {
                    setState(() {
                      fromItemName = val;
                      _updateToCurrencyField();
                    });
                  },
                  controller: fromAmountController,
                  onChanged: (val) {
                    setState(() {
                      _isFromFieldEditing = true;
                      errorMessage = '';
                      _updateToCurrencyField();
                    });
                  },
                  color: Colors.greenAccent.shade100,
                  items: controller.currencyItems.map((e) => e.name).toList(),
                  dropdownFontSize: dropdownFontSize,
                  inputFontSize: inputFontSize,
                  resultFontSize: resultFontSize,
                ),

                SizedBox(height: spacingHeight),

                _buildConverterCard(
                  label: "To Currency",
                  currency: toCurrencyItemName!,
                  onCurrencyChanged: (val) {
                    setState(() {
                      toCurrencyItemName = val;
                      if (_isFromFieldEditing) {
                        _updateToCurrencyField();
                      } else {
                        _updateFromField();
                      }
                    });
                  },
                  controller: toCurrencyAmountController,
                  onChanged: (val) {
                    setState(() {
                      _isFromFieldEditing = false;
                      errorMessage = '';
                      _updateFromField();
                    });
                  },
                  color: Colors.blue.shade100,
                  items: controller.currencyItems.map((e) => e.name).toList(),
                  dropdownFontSize: dropdownFontSize,
                  inputFontSize: inputFontSize,
                  resultFontSize: resultFontSize,
                ),

                SizedBox(height: spacingHeight),

                if (controller.goldItems.isNotEmpty && toGoldItemName != null)
                  _buildConverterCard(
                    label: "To Gold",
                    currency: toGoldItemName!,
                    onCurrencyChanged: (val) {
                      setState(() {
                        toGoldItemName = val;
                        _updateToCurrencyField();
                      });
                    },
                    value: _convertToItem(fromItemName!, toGoldItemName!, isGold: true),
                    color: Colors.amber.shade100,
                    items: controller.goldItems.map((e) => e.name).toList(),
                    dropdownFontSize: dropdownFontSize,
                    resultFontSize: resultFontSize,
                  ),
              ],
            ),
          ),
        ),

        if (_isBottomBannerLoaded && _bottomBanner != null)
          SizedBox(
            width: _bottomBanner!.size.width.toDouble(),
            height: _bottomBanner!.size.height.toDouble(),
            child: AdWidget(ad: _bottomBanner!),
          ),
      ],
    );
  }

  Widget _buildConverterCard({
    required String label,
    required String currency,
    required Function(String) onCurrencyChanged,
    required List<String> items,
    Color? color,
    TextEditingController? controller,
    Function(String)? onChanged,
    String? value,
    double dropdownFontSize = 16,
    double inputFontSize = 16,
    double resultFontSize = 22,
  }) {
    final width = MediaQuery.of(context).size.width;
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: color ?? Colors.white,
      child: Padding(
        padding: EdgeInsets.all(width * 0.04),
        child: Row(
          children: [
            Flexible(
              child: DropdownButton<String>(
                isExpanded: true,
                value: currency,
                onChanged: (val) => onCurrencyChanged(val!),
                underline: const SizedBox(),
                style: TextStyle(fontSize: dropdownFontSize, fontWeight: FontWeight.bold, color: Colors.black),
                items: items.map((c) {
                  final flag = CurrencyFlag.emojiOf(c);
                  return DropdownMenuItem(
                    value: c,
                    child: Row(
                      children: [
                        if (flag != null) ...[
                          Text(flag, style: TextStyle(fontSize: dropdownFontSize)),
                          SizedBox(width: width * 0.02),
                        ],
                        Expanded(
                          child: Text(
                            c,
                            style: TextStyle(fontSize: dropdownFontSize),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            softWrap: false,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(width: width * 0.03),
            Expanded(
              child: controller != null
                  ? TextField(
                      controller: controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,4}'))],
                      decoration: InputDecoration(
                        labelText: label,
                        labelStyle: TextStyle(fontSize: inputFontSize * 0.9),
                        border: const OutlineInputBorder(),
                      ),
                      style: TextStyle(fontSize: inputFontSize),
                      onChanged: onChanged,
                    )
                  : Text(
                      value ?? "0.00",
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(fontSize: resultFontSize, fontWeight: FontWeight.bold),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _updateToCurrencyField() {
    final result = _convertToItem(fromItemName!, toCurrencyItemName!);
    toCurrencyAmountController.text = result;
  }

  void _updateFromField() {
    final result = _convertFromItem(fromItemName!, toCurrencyItemName!);
    fromAmountController.text = result;
  }

  String _convertToItem(String fromName, String toName, {bool isGold = false}) {
    if (fromAmountController.text.trim().isEmpty) return "0.00";

    final input = double.tryParse(fromAmountController.text.replaceAll(',', ''));
    if (input == null || input <= 0) {
      setState(() => errorMessage = 'Please enter a valid amount greater than 0');
      return "0.00";
    }

    final from = controller.getItemByName(fromName);
    final to = controller.getItemByName(toName);

    if (from == null || to == null) {
      setState(() => errorMessage = 'Invalid item selected');
      return "0.00";
    }

    final bool isBuy = _conversionType.value == 'buy';
    final double fromPrice = isBuy ? from.buyPrice : from.sellPrice;
    final double toPrice = isBuy ? to.buyPrice : to.sellPrice;

    if (toPrice == 0) {
      setState(() => errorMessage = 'Conversion price is zero');
      return "0.00";
    }

    double result;

    if (from.name.toUpperCase() == "MMK") {
      result = input / toPrice;
    } else if (to.name.toUpperCase() == "MMK") {
      result = input * fromPrice;
    } else {
      result = (input * fromPrice) / toPrice;
    }

    return result.toStringAsFixed(2);
  }

  String _convertFromItem(String fromName, String toName) {
    if (toCurrencyAmountController.text.trim().isEmpty) return "0.00";

    final input = double.tryParse(toCurrencyAmountController.text.replaceAll(',', ''));
    if (input == null || input <= 0) {
      setState(() => errorMessage = 'Please enter a valid amount greater than 0');
      return "0.00";
    }

    final from = controller.getItemByName(fromName);
    final to = controller.getItemByName(toName);

    if (from == null || to == null) {
      setState(() => errorMessage = 'Invalid item selected');
      return "0.00";
    }

    final bool isBuy = _conversionType.value == 'buy';
    final double fromPrice = isBuy ? from.buyPrice : from.sellPrice;
    final double toPrice = isBuy ? to.buyPrice : to.sellPrice;

    if (fromPrice == 0) {
      setState(() => errorMessage = 'Conversion price is zero');
      return "0.00";
    }

    double result;

    if (from.name.toUpperCase() == "MMK") {
      result = input * toPrice;
    } else if (to.name.toUpperCase() == "MMK") {
      result = input / fromPrice;
    } else {
      result = (input * toPrice) / fromPrice;
    }

    return result.toStringAsFixed(2);
  }
}