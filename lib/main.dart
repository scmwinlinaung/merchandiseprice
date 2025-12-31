import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
//import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive/hive.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
import 'package:myanmarmarketprice/common/utils/app_config.dart';
import 'package:myanmarmarketprice/constants/app_constant.dart';
import 'package:myanmarmarketprice/services/app_service.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'common/routes/route.dart';
import 'constants/theme.dart';

void main() async {
  // await dotenv.load(fileName: ".env");
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  //unawaited(MobileAds.instance.initialize());
  // String baseHttpUrl = dotenv.env['BASEHTTPURL']!;
  AppConfig.create(
      appName: AppConstant.appName,
      // apiHttp: "https://merchandiseprice-api.onrender.com/api/v1",
      //apiHttp: "http://192.168.1.130:7000/api/v1",
      apiHttp: "http://${AppConstant.host}:${AppConstant.port}/api/v1",
      apiWebsocket: "",
      flavor: Flavor.dev,
      session: 6000);
  final box = await _initHiveData();
  AppService appService = AppService();
  // generating jwt token
  await box.delete(AppConstant.jwtSecureToken);
  final token = await appService.generateToken();
  box.put(AppConstant.jwtSecureToken, token);
  runApp(const MyApp());
}

Future<Box> _initHiveData() async {
  Directory directory = await path_provider.getApplicationDocumentsDirectory();
  Hive.init(directory.path);
  return Hive.openBox(AppConstant.hiveBoxName);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multimedia',
      theme: ThemeConstant.lightTheme,
      darkTheme: ThemeConstant.darkTheme,
      initialRoute: MerchandisePriceRoute.splash,
      routes: RoutePage.routes,
    );
  }
}
