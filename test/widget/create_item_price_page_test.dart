
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/pages/admin/item_price/create_item_price_page.dart';

void main() {
  testWidgets('CreateItemPricePage UI Test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const GetMaterialApp(
        home:  CreateItemPricePage(),
      ),
    );

    // Check presence of form fields
    expect(find.text('Buy Price'), findsOneWidget);
    expect(find.text('Sell Price'), findsOneWidget);
    expect(find.text('Status'), findsOneWidget);

    // Try submitting without filling
    await tester.tap(find.text('Create'));
    await tester.pump();

    expect(find.text('Required'), findsWidgets);
  });
}
