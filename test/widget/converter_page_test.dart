
//import 'package:flutter_test/flutter_test.dart';
//import 'package:get/get.dart';
//import 'package:myanmarmarketprice/controllers/converter_controller.dart';
//import 'package:myanmarmarketprice/models/item.dart';
//import 'package:myanmarmarketprice/pages/converter/converter_page.dart';

//void main() {
//  TestWidgetsFlutterBinding.ensureInitialized();

//  group('ConverterPage Widget Tests', () {
//    setUp(() {
//      final controller = Get.put(ConverterController());
//      controller.currencyItems.assignAll([Item.MMK()]);
//      controller.goldItems.assignAll([]);
//      controller.items.assignAll(controller.currencyItems);
//    });

//    testWidgets('loads UI without crashing', (tester) async {
//      await tester.pumpWidget(const GetMaterialApp(home: const ConverterPage()));
//      await tester.pumpAndSettle();

//      //expect(find.text('MMK'), findsWidgets);
//    });
//  });
//}
