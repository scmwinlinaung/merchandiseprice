import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/controllers/admin_controller.dart';
import 'package:myanmarmarketprice/models/item_price.dart';

void main() {
  
  group('AdminController Unit Tests', () {
    late AdminController controller;

    setUp(() {
      controller = AdminController();
      Get.put(controller);
    });

    test('Initial loading state should be false', () {
      expect(controller.isLoading.value, false);
    });

    test('Create item price triggers update', () async {
      final itemPrice = ItemPrice(
        id: '',
        locationId: 'loc1',
        itemId: 'item1',
        buyPrice: 100,
        sellPrice: 120,
        buyPriceChanges: 1,
        sellPriceChanges: 1,
        status: 'UP',
        createdDatetime: DateTime.now(),
        modifiedDatetime: DateTime.now(),
      );

      await controller.createItemPrice(itemPrice);

      // You can assert effects like state changes or mock service calls
      expect(controller.isLoading.value, false);
    });
  });
}
