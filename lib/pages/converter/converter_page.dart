import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController amountController =
      TextEditingController(text: '1');

  final List<String> currencies = ['MMK', 'USD', 'EUR', 'THB'];
  final List<String> goldUnits = ['Gold (Kyat)', 'Gold (Gram)', 'Gold (Ounce)'];

  String fromCurrency = 'USD';
  String toCurrency = 'MMK';
  String toGoldUnit = 'Gold (Kyat)';
  String errorMessage = '';

  final Map<String, double> currencyRates = {
    'MMK': 1,
    'USD': 2100,
    'EUR': 2300,
    'THB': 60,
  };

  final Map<String, double> goldRates = {
    'Gold (Kyat)': 4800000,
    'Gold (Gram)': 140000,
    'Gold (Ounce)': 4000000,
  };

  @override
  Widget build(BuildContext context) {
    final spacing = SizedBox(height: MediaQuery.of(context).size.width * 0.05);

    return Scaffold(
      
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: 16.0, vertical: MediaQuery.of(context).size.height * 0.25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Error message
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

            // Input
            _buildConverterCard(
              label: "From",
              currency: fromCurrency,
              onCurrencyChanged: (val) => setState(() => fromCurrency = val),
              controller: amountController,
              color: Colors.greenAccent.shade100,
            ).animate().slideX(begin: -1).fadeIn(),

            spacing,

            // To Currency
            _buildConverterCard(
              label: "To",
              currency: toCurrency,
              onCurrencyChanged: (val) => setState(() => toCurrency = val),
              value: _convertToCurrency(),
              color: Colors.blue.shade100,
            ).animate().slideX(begin: 1).fadeIn(),

            spacing,

            // To Gold
            _buildConverterCard(
              label: "To",
              currency: toGoldUnit,
              onCurrencyChanged: (val) => setState(() => toGoldUnit = val),
              value: _convertToGold(),
              color: Colors.amber.shade100,
              isGold: true,
            ).animate(delay: 300.ms).slideX(begin: -1).fadeIn(),
          ],
        ),
      ),
    );
  }

  Widget _buildConverterCard({
    required String label,
    required String currency,
    required Function(String) onCurrencyChanged,
    Color? color,
    TextEditingController? controller,
    String? value,
    bool isGold = false,
  }) {
    final items = isGold ? goldUnits : currencies;

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: color ?? Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButton<String>(
                value: currency,
                onChanged: (val) => onCurrencyChanged(val!),
                underline: const SizedBox(),
                isDense: true,
                iconSize: 20,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
                items: items
                    .map((c) => DropdownMenuItem(
                          value: c,
                          alignment: Alignment.center,
                          child: Text(c),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: controller != null
                  ? TextField(
                      controller: controller,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Enter amount",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (val) {
                        setState(() {
                          errorMessage = '';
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

  String _convertToCurrency() {
    final input = double.tryParse(amountController.text.replaceAll(',', ''));
    if (input == null || input <= 0) {
      setState(() {
        errorMessage = 'Please enter a valid amount greater than 0';
      });
      return "0.00";
    }

    double fromRate = currencyRates[fromCurrency]!;
    double toRate = currencyRates[toCurrency]!;

    double result = (input * fromRate) / toRate;
    return result.toStringAsFixed(2);
  }

  String _convertToGold() {
    final input = double.tryParse(amountController.text.replaceAll(',', ''));
    if (input == null || input <= 0) {
      setState(() {
        errorMessage = 'Please enter a valid amount greater than 0';
      });
      return "0.00";
    }

    double fromRate = currencyRates[fromCurrency]!;
    double goldRate = goldRates[toGoldUnit]!;

    double result = (input * fromRate) / goldRate;
    return result.toStringAsFixed(4);
  }
}
