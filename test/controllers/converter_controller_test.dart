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

    test('convert MMK to USD', () {
      final result = controller.convertAmount(fromName: 'MMK', toName: 'USD', input: 2100);
      expect(result, '1.00');
    });

    test('convert USD to MMK', () {
      final result = controller.convertAmount(fromName: 'USD', toName: 'MMK', input: 1);
      expect(result, '2100.00');
    });

    test('convert USD to JPY', () {
      final result = controller.convertAmount(fromName: 'USD', toName: 'JPY', input: 1);
      expect(result, (2100 / 14.5).toStringAsFixed(2));
    });

    test('convert with missing item returns 0.00', () {
      final result = controller.convertAmount(fromName: 'USD', toName: 'UNKNOWN', input: 1);
      expect(result, '0.00');
    });

    test('convert with zero sell price returns 0.00', () {
      final now = DateTime.now();
      controller.items.add(Item(
        id: '4',
        name: 'ZERO',
        marketId: '',
        locationId: '',
        unit: 'Z',
        buyPrice: 0,
        sellPrice: 0,
        buyPriceChanges: 0,
        sellPriceChanges: 0,
        status: Status.UNCHANGE,
        marketName: 'Currency',
        time: now,
        createdDatetime: now,
        modifiedDatetime: now,
      ));

      final result = controller.convertAmount(fromName: 'MMK', toName: 'ZERO', input: 1000);
      expect(result, '0.00');
    });
  });
}
