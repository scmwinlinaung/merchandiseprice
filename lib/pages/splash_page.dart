import 'dart:async';
import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
import '../constants/color_constant.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  SplashPageState createState() => SplashPageState();
}

class SplashPageState extends State<SplashPage> {
  startTime() async {
    var duration = const Duration(milliseconds: 300);
    return Timer(duration, navigationPage);
  }

  void navigationPage() async {
    Future.sync(() {
      Navigator.of(context).pushNamed(MerchandisePriceRoute.dashboard);
    });
  }

  @override
  void initState() {
    startTime();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.light,
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.contain,
                image: AssetImage("assets/images/splash.jpg"))),
      ),
    );
  }
}
