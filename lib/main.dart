import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive/hive.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
import 'package:myanmarmarketprice/common/utils/app_config.dart';

import 'package:path_provider/path_provider.dart' as path_provider;

import 'common/routes/route.dart';
import 'constants/theme.dart';

void main() async {
  // await dotenv.load(fileName: ".env");
  WidgetsFlutterBinding.ensureInitialized();

  // String baseHttpUrl = dotenv.env['BASEHTTPURL']!;
  AppConfig.create(
      appName: "MyanMarket",
      apiHttp: "http://127.0.0.1:7000/api/v1",
      apiWebsocket: "",
      flavor: Flavor.dev,
      session: 6000);
  await _initHiveData();
  runApp(const MyApp());
}

Future<void> _initHiveData() async {
  Directory directory = await path_provider.getApplicationDocumentsDirectory();
  Hive.init(directory.path);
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
      initialRoute: MyanmarMarketPriceRoute.splash,
      routes: RoutePage.routes,
    );
  }
}
