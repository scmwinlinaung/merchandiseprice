import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/controllers/admin_controller.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/market.dart';

class CreateItemPage extends StatefulWidget {
  const CreateItemPage({super.key});

  @override
  State<CreateItemPage> createState() => _CreateItemPageState();
}

class _CreateItemPageState extends State<CreateItemPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _unitController = TextEditingController();

  final AdminController adminController = Get.put(AdminController());

  @override
  void initState() {
    super.initState();
    adminController.fetchMarkets();
  }

  void _submit() async {
    if (_formKey.currentState!.validate() &&
        adminController.selectedMarket.value != null) {
      final item = Item(
        id: '',
        name: _nameController.text,
        marketId: adminController.selectedMarket.value!.id,
        locationId: '',
        unit: _unitController.text,
        buyPrice: 0,
        sellPrice: 0,
        buyPriceChanges: 0,
        sellPriceChanges: 0,
        status: Status.UNCHANGE,
        marketName: adminController.selectedMarket.value!.name,
        time: DateTime.now(),
        createdDatetime: DateTime.now(),
        modifiedDatetime: DateTime.now(),
      );
      print("item = " + item.toJson().toString());
      await adminController.createItem(item);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
        
          const SnackBar(content: Text('Item created successfully ✅'),
          backgroundColor: Colors.green,
            duration:  Duration(seconds: 2),
          ),
        );
        Future.delayed(const Duration(milliseconds: 1500), () {
          if (mounted) Get.back();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.textScalerOf(context);
    final double fontSize = textScaler.scale(16);

    return Scaffold(
      appBar: AppBar(
        title: Text('Create Item', style: TextStyle(fontSize: fontSize + 2, color: ColorConstant.light)),
      ),
      body: Obx(() {
        if (adminController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                DropdownButtonFormField<Market>(
                  value: adminController.selectedMarket.value,
                  onChanged: (val) => adminController.selectedMarket.value = val,
                  items: adminController.marketList.map((market) {
                    return DropdownMenuItem(
                      value: market,
                      child: Text(market.name, style: TextStyle(fontSize: fontSize)),
                    );
                  }).toList(),
                  decoration: InputDecoration(
                    labelText: 'Market',
                    labelStyle: TextStyle(fontSize: fontSize),
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) => value == null ? 'Please select a market' : null,
                ),
                const SizedBox(height: 12),
                _buildTextField('Name', _nameController, fontSize),
                _buildTextField('Unit', _unitController, fontSize),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: _submit,
                  child: Text("Create", style: TextStyle(fontSize: fontSize, color: Colors.white)),
                )
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, double fontSize) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontSize: fontSize),
          border: const OutlineInputBorder(),
        ),
        style: TextStyle(fontSize: fontSize),
        validator: (value) => value == null || value.isEmpty ? 'Required' : null,
      ),
    );
  }
}
