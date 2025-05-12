import 'package:get/get.dart';
import 'package:myanmarmarketprice/models/item.dart';
import 'package:myanmarmarketprice/models/item_price.dart';
import 'package:myanmarmarketprice/models/location.dart';
import 'package:myanmarmarketprice/models/market.dart';
import 'package:myanmarmarketprice/services/admin_service.dart';

class AdminController extends GetxController {
  final AdminService _adminService = AdminService();

  // Reactive lists
  final itemList = <Item>[].obs;
  final marketList = <Market>[].obs;
  final locationList = <Location>[].obs;

  // Selected dropdown values
  final selectedItem = Rxn<Item>();
  final selectedMarket = Rxn<Market>();
  final selectedLocation = Rxn<Location>();
  
  // Loading state
  final isLoading = false.obs;
  
  Future<void> fetchItems(String marketId, String locationId) async {
    isLoading.value = true;
    final items = await _adminService.retrieveItems(marketId, locationId);
    itemList.assignAll(items);
    if (items.isNotEmpty) selectedItem.value = items.first;
    isLoading.value = false;
  }

  Future<void> fetchMarkets() async {
    isLoading.value = true;
    final markets = await _adminService.retrieveMarkets();
    marketList.assignAll(markets);
    if (markets.isNotEmpty) selectedMarket.value = markets.first;
    isLoading.value = false;
  }

  Future<void> fetchLocations() async {
    isLoading.value = true;
    final locations = await _adminService.retrieveLocation();
    locationList.assignAll(locations);
    if (locations.isNotEmpty) selectedLocation.value = locations.first;
    isLoading.value = false;
  }

  Future<void> createItemPrice(ItemPrice itemPrice) async {
    await _adminService.createItemPrice(itemPrice);
    Get.snackbar("Success", "✅ Item price created");
    update();
  }

  Future<void> createItem(Item item) async {
    await _adminService.createItem(item);
    Get.snackbar("Success", "✅ Item created");
    update();
  }
}
