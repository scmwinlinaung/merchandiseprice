import 'package:flutter/widgets.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
import 'package:myanmarmarketprice/pages/dashboard/currency_history_page.dart';
import 'package:myanmarmarketprice/pages/dashboard/currency_list_page.dart';
import 'package:myanmarmarketprice/pages/dashboard/dashboard_page.dart';

import '../../pages/splash_page.dart';

class RoutePage {
  static final routes = <String, WidgetBuilder>{
    MerchandisePriceRoute.splash: (context) => SplashPage(),
    MerchandisePriceRoute.dashboard: (context) => Dashboard(),
    MerchandisePriceRoute.currencyListing: (context) =>
        const CurrencyListPage(),
    MerchandisePriceRoute.currencyHistory: (context) =>
        const CurrencyHistoryPage()
  };
}
