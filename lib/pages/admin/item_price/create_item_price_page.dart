import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/controllers/admin_controller.dart';
import 'package:myanmarmarketprice/models/item_price.dart';
import 'package:myanmarmarketprice/models/item.dart';

class CreateItemPricePage extends StatefulWidget {
  const CreateItemPricePage({super.key});

  @override
  State<CreateItemPricePage> createState() => _CreateItemPricePageState();
}
// ... your imports remain the same

class _CreateItemPricePageState extends State<CreateItemPricePage> {
  final _formKey = GlobalKey<FormState>();
  final _buyPriceController = TextEditingController();
  final _sellPriceController = TextEditingController();

  final adminController = Get.put(AdminController());

  final RxDouble _originalBuyPrice = 0.0.obs;
  final RxDouble _originalSellPrice = 0.0.obs;
  final RxDouble _buyChange = 0.0.obs;
  final RxDouble _sellChange = 0.0.obs;
  final RxString _selectedStatus = 'UNCHANGE'.obs;

  final List<String> _statuses = ['UP', 'DOWN', 'UNCHANGE'];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await adminController.fetchMarkets();
      await adminController.fetchLocations();
      final selectedMarket = adminController.selectedMarket.value;
      final selectedLocation = adminController.selectedLocation.value;
      if (selectedMarket != null && selectedLocation != null) {
        await adminController.fetchItems(selectedMarket.id, selectedLocation.id);
        var item = adminController.selectedItem.value;
        if (item != null) {
          _originalBuyPrice.value = item.buyPrice ;
          _originalSellPrice.value = item.sellPrice ;
          _buyPriceController.text = _originalBuyPrice.value.toStringAsFixed(2);
          _sellPriceController.text = _originalSellPrice.value.toStringAsFixed(2);
          }
        
      }
    });

    _buyPriceController.addListener(() {
      final newPrice = double.tryParse(_buyPriceController.text) ?? 0;
   
      _buyChange.value = newPrice - _originalBuyPrice.value;
      _updateStatus();
    });

    _sellPriceController.addListener(() {
      final newPrice = double.tryParse(_sellPriceController.text) ?? 0;
      _sellChange.value = newPrice - _originalSellPrice.value;
      _updateStatus();
    });
  }

  void _updateStatus() {
    if (_buyChange.value > 0 || _sellChange.value > 0) {
      _selectedStatus.value = 'UP';
    } else if (_buyChange.value < 0 || _sellChange.value < 0) {
      _selectedStatus.value = 'DOWN';
    } else {
      _selectedStatus.value = 'UNCHANGE';
    }
  }

  void _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      final itemPrice = ItemPrice(
        locationId: adminController.selectedLocation.value?.id ?? '',
        itemId: adminController.selectedItem.value?.id ?? '',
        buyPrice: double.parse(_buyPriceController.text),
        sellPrice: double.parse(_sellPriceController.text),
        buyPriceChanges: _buyChange.value,
        sellPriceChanges: _sellChange.value,
        status: _selectedStatus.value,
        createdDatetime: DateTime.now(),
        modifiedDatetime: DateTime.now(),
        id: '',
      );

      await adminController.createItemPrice(itemPrice);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Item Price Created ✅'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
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
    final fontSize = textScaler.scale(16);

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
                      adminController.fetchItems(val.id, adminController.selectedLocation.value?.id ?? '');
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
                  _buildDropdown<Item>(
                    label: 'Item',
                    value: adminController.selectedItem.value,
                    items: adminController.itemList,
                    onChanged: (item) {
                      adminController.selectedItem.value = item;
                      if (item != null) {
                        _originalBuyPrice.value = item.buyPrice ;
                        _originalSellPrice.value = item.sellPrice ;
                        _buyPriceController.text = _originalBuyPrice.value.toStringAsFixed(2);
                        _sellPriceController.text = _originalSellPrice.value.toStringAsFixed(2);
                      }
                    },
                    getLabel: (i) => i.name,
                    fontSize: fontSize,
                  ),
                const SizedBox(height: 12),
                _buildTextField('Buy Price', _buyPriceController, fontSize),
                _buildTextField('Sell Price', _sellPriceController, fontSize),
                Obx(() => _buildReactiveReadOnlyField('Buy Price Change', _buyChange, fontSize)),
                Obx(() => _buildReactiveReadOnlyField('Sell Price Change', _sellChange, fontSize)),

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
                          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
                          TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Confirm')),
                        ],
                      ),
                    );
                    if (confirmed == true) {
                      _submit();
                    }
                  },
                  child: Text('Create', style: TextStyle(fontSize: fontSize, color: ColorConstant.light, fontWeight: FontWeight.bold)),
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

  Widget _buildReactiveReadOnlyField(String label, RxDouble value, double fontSize) {
  final controller = TextEditingController(text: value.value.toStringAsFixed(2));

  // Update the text whenever the value changes
  ever(value, (_) {
    controller.text = value.value.toStringAsFixed(2);
  });

  return Padding(
    padding: const EdgeInsets.only(bottom: 12.0),
    child: TextFormField(
      controller: controller,
      readOnly: true,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: fontSize),
        border: const OutlineInputBorder(),
      ),
      style: TextStyle(fontSize: fontSize),
    ),
  );
}

}
