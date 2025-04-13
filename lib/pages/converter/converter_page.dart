import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';  // For TextInputFormatter
import '../../controllers/converter_controller.dart';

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

  @override
  void initState() {
    super.initState();
    controller.retrieveItems().then((_) {
      setState(() {
        fromItemName = controller.currencyItems.firstOrNull?.name;
        toCurrencyItemName = controller.currencyItems.lastOrNull?.name;
        if (controller.goldItems.isNotEmpty) {
          toGoldItemName = controller.goldItems.first.name;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final spacing = SizedBox(height: MediaQuery.of(context).size.width * 0.05);

    return Scaffold(
      body: Obx(() {
        if (controller.items.isEmpty ||
            fromItemName == null ||
            toCurrencyItemName == null ||
            (controller.goldItems.isNotEmpty && toGoldItemName == null)) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: MediaQuery.of(context).size.height * 0.25,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    errorMessage,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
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
              ).animate().slideX(begin: -1).fadeIn(),

              spacing,

              _buildConverterCard(
                label: "To Currency",
                currency: toCurrencyItemName!,
                onCurrencyChanged: (val) => setState(() => toCurrencyItemName = val),
                value: _convertToItem(fromItemName!, toCurrencyItemName!),
                color: Colors.blue.shade100,
                items: controller.currencyItems.map((e) => e.name).toList(),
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
                ).animate(delay: 300.ms).slideX(begin: -1).fadeIn(),
            ],
          ),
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
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              items: items
                  .map((c) => DropdownMenuItem(
                        value: c,
                        child: Text(c),
                      ))
                  .toList(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: controller != null
                  ? TextField(
                      controller: controller,
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')), // Only allow numbers and decimal point
                      ],
                      decoration: const InputDecoration(
                        labelText: "Enter amount",
                        border: OutlineInputBorder(),
                      ),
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
                      style: const TextStyle(
                        fontSize: 22,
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
