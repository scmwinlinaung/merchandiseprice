import 'package:flutter/widgets.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
import 'package:myanmarmarketprice/pages/dashboard/dashboard_page.dart';

import '../../pages/splash_page.dart';

class RoutePage {
  static final routes = <String, WidgetBuilder>{
    MyanmarMarketPriceRoute.splash: (context) => SplashPage(),
    MyanmarMarketPriceRoute.dashboard: (context) => Dashboard()
  };
}
