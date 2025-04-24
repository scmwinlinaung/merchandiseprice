import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/controllers/converter_controller.dart';
import 'package:myanmarmarketprice/models/item.dart';

void main() {
  group('ConverterController', () {
    late ConverterController controller;

    setUp(() {
      controller = ConverterController();

      final now = DateTime.now();

      controller.items.assignAll([
        Item(
          id: '1',
          name: 'MMK',
          marketId: 'm1',
          locationId: 'l1',
          unit: 'MMK',
          buyPrice: 1,
          sellPrice: 1,
          buyPriceChanges: 0,
          sellPriceChanges: 0,
          status: Status.UNCHANGE,
          marketName: 'Currency',
          time: now,
          createdDatetime: now,
          modifiedDatetime: now,
        ),
        Item(
          id: '2',
          name: 'USD',
          marketId: 'm1',
          locationId: 'l1',
          unit: 'USD',
          buyPrice: 2080,
          sellPrice: 2100,
          buyPriceChanges: 10,
          sellPriceChanges: 15,
          status: Status.UP,
          marketName: 'Currency',
          time: now,
          createdDatetime: now,
          modifiedDatetime: now,
        ),
        Item(
          id: '3',
          name: 'JPY',
          marketId: 'm1',
          locationId: 'l1',
          unit: 'JPY',
          buyPrice: 14.2,
          sellPrice: 14.5,
          buyPriceChanges: -0.2,
          sellPriceChanges: -0.3,
          status: Status.DOWN,
          marketName: 'Currency',
          time: now,
          createdDatetime: now,
          modifiedDatetime: now,
        ),
      ]);
    });

    test('currencyItems filters only "Currency"', () {
      final result = controller.currencyItems;
      expect(result.length, 3);
      expect(result.every((item) => item.marketName == "Currency"), true);
    });

    test('goldItems returns empty when no gold market', () {
      final result = controller.goldItems;
      expect(result, isEmpty);
    });

    test('getItemByName returns correct item', () {
      final item = controller.getItemByName('USD');
      expect(item?.name, 'USD');
      expect(item?.sellPrice, 2100);
    });

    test('getItemByName returns null for unknown item', () {
      final item = controller.getItemByName('EUR');
      expect(item, isNull);
    });
  });
}
