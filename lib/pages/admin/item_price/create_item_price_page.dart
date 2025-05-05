import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/controllers/admin_controller.dart';
import 'package:myanmarmarketprice/models/item_price.dart';

class CreateItemPricePage extends StatefulWidget {
  const CreateItemPricePage({super.key});

  @override
  State<CreateItemPricePage> createState() => _CreateItemPricePageState();
}

class _CreateItemPricePageState extends State<CreateItemPricePage> {
  final _formKey = GlobalKey<FormState>();
  final _buyPriceController = TextEditingController();
  final _sellPriceController = TextEditingController();
  final _buyChangeController = TextEditingController();
  final _sellChangeController = TextEditingController();

  final adminController = Get.put(AdminController());

  final List<String> _statuses = ['UP', 'DOWN', 'UNCHANGE'];
  final RxString _selectedStatus = 'UNCHANGE'.obs;

@override
void initState() {
  super.initState();

  // Wait for market and location data to load first
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    await adminController.fetchMarkets();
    await adminController.fetchLocations();

    // ✅ Fetch items after market is loaded
    final selectedMarket = adminController.selectedMarket.value;
    if (selectedMarket != null) {
      await adminController.fetchItems(selectedMarket.id);
    }
  });
}

  void _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      final itemPrice = ItemPrice(
        locationId: adminController.selectedLocation.value?.id ?? '',
        itemId: adminController.selectedItem.value?.id ?? '',
        buyPrice: double.parse(_buyPriceController.text),
        sellPrice: double.parse(_sellPriceController.text),
        buyPriceChanges: double.parse(_buyChangeController.text),
        sellPriceChanges: double.parse(_sellChangeController.text),
        status: _selectedStatus.value,
        createdDatetime: DateTime.now(),
        modifiedDatetime: DateTime.now(),
        id: '',
      );

      await adminController.createItemPrice(itemPrice);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
         const SnackBar(
            content:  Text('Item Price Created ✅'),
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
        title: Text('Create Item Price', style: TextStyle(fontSize: fontSize + 2, color: ColorConstant.light)),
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
                _buildDropdown(
                  label: 'Market',
                  value: adminController.selectedMarket.value,
                  items: adminController.marketList,
                  onChanged: (val) {
                    adminController.selectedMarket.value = val;
                    if (val != null) {
                      print("selected market: ${val.id}");
                      adminController.fetchItems(val.id);
                    }
                  },
                  getLabel: (m) => m.name,
                  fontSize: fontSize,
                ),
                const SizedBox(height: 12),
                _buildDropdown(
                  label: 'Location',
                  value: adminController.selectedLocation.value,
                  items: adminController.locationList,
                  onChanged: (val) => adminController.selectedLocation.value = val,
                  getLabel: (l) => l.state,
                  fontSize: fontSize,
                ),
                const SizedBox(height: 12),
                if (adminController.itemList.isNotEmpty)
                  _buildDropdown(
                    label: 'Item',
                    value: adminController.selectedItem.value,
                    items: adminController.itemList,
                    onChanged: (val) => adminController.selectedItem.value = val,
                    getLabel: (i) => i.name,
                    fontSize: fontSize,
                  ),
                const SizedBox(height: 12),
                _buildTextField('Buy Price', _buyPriceController, fontSize),
                _buildTextField('Sell Price', _sellPriceController, fontSize),
                _buildTextField('Buy Price Change', _buyChangeController, fontSize),
                _buildTextField('Sell Price Change', _sellChangeController, fontSize),
                const SizedBox(height: 12),
                Obx(() => DropdownButtonFormField<String>(
                      value: _selectedStatus.value,
                      items: _statuses
                          .map((s) => DropdownMenuItem(value: s, child: Text(s, style: TextStyle(fontSize: fontSize))))
                          .toList(),
                      onChanged: (val) => _selectedStatus.value = val!,
                      decoration: InputDecoration(
                        labelText: 'Status',
                        labelStyle: TextStyle(fontSize: fontSize),
                        border: const OutlineInputBorder(),
                      ),
                    )),
                const SizedBox(height: 20),
              ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: ColorConstant.primary,
    padding: const EdgeInsets.symmetric(vertical: 16.0),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
  ),
  onPressed: () async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm'),
        content: const Text('Are you sure you want to create this item price?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      _submit();
    }
  },
  child: Text(
    'Create',
    style: TextStyle(
      fontSize: fontSize,
      color: ColorConstant.light,
      fontWeight: FontWeight.bold,
    ),
  ),
),

              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
    required String Function(T) getLabel,
    required double fontSize,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: fontSize),
        border: const OutlineInputBorder(),
      ),
      items: items
          .map((item) => DropdownMenuItem(
                value: item,
                child: Text(getLabel(item), style: TextStyle(fontSize: fontSize)),
              ))
          .toList(),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, double fontSize) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
