import 'package:flutter/widgets.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
import 'package:myanmarmarketprice/pages/admin/item/create_item_page.dart';
import 'package:myanmarmarketprice/pages/admin/item_price/create_item_price_page.dart';
import 'package:myanmarmarketprice/pages/category/currency/currency_history_page.dart';
import 'package:myanmarmarketprice/pages/category/currency/currency_list_page.dart';
import 'package:myanmarmarketprice/pages/category/gold/gold_list_page.dart';
import 'package:myanmarmarketprice/pages/category/petrol_and_diseal/petrol_and_diseal_history_page.dart';
import 'package:myanmarmarketprice/pages/category/petrol_and_diseal/petrol_and_diseal_list_page.dart';
import 'package:myanmarmarketprice/pages/category/vegetable/vegetable_history_page.dart';
import 'package:myanmarmarketprice/pages/category/vegetable/vegetable_list_page.dart';
import 'package:myanmarmarketprice/pages/dashboard/dashboard_page.dart';

import '../../pages/category/gold/gold_history_page.dart';
import '../../pages/splash_page.dart';

class RoutePage {
  static final routes = <String, WidgetBuilder>{
    MerchandisePriceRoute.splash: (context) => SplashPage(),
    MerchandisePriceRoute.dashboard: (context) => Dashboard(),
    MerchandisePriceRoute.currencyListing: (context) =>
        const CurrencyListPage(),
    MerchandisePriceRoute.currencyHistory: (context) =>
        const CurrencyHistoryPage(),
    MerchandisePriceRoute.goldListing: (context) => const GoldListPage(),
    MerchandisePriceRoute.goldHistory: (context) => const GoldHistoryPage(),
    MerchandisePriceRoute.vegetableListing: (context) =>
        const VegetableListPage(),
    MerchandisePriceRoute.vegetableHistory: (context) =>
        const VegetableHistoryPage(),
    MerchandisePriceRoute.petrolAndDisealListing: (context) =>
        const PetrolAndDisealListPage(),
    MerchandisePriceRoute.petrolAndDisealHistory: (context) =>
        const PetrolAndDisealHistoryPage(),
    MerchandisePriceRoute.createItemPrice:(context) => const CreateItemPricePage(),
    MerchandisePriceRoute.createItem:(context) => const CreateItemPage(),
  };
}
