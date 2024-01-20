import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';
import '../constants/color_constant.dart';
import '../constants/widget_constant.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  SplashPageState createState() => SplashPageState();
}

class SplashPageState extends ConsumerState<SplashPage> {
  late StreamSubscription<InternetStatus> listener;
  startTime() async {
    var duration = const Duration(milliseconds: 500);
    return Timer(duration, navigationPage);
  }

  void navigationPage() async {
    Future.sync(() {
      Navigator.of(context).pushNamedAndRemoveUntil(
          MyanmarMarketPriceRoute.dashboard, (route) => false);
    });
  }

  @override
  void initState() {
    listener =
        InternetConnection().onStatusChange.listen((InternetStatus status) {
      switch (status) {
        case InternetStatus.connected:
          Future.sync(() {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.white,
              content: Row(
                children: [
                  SizedBox(
                    width: context.width * 0.8,
                    child: const Text(
                      WidgetConstant.connectionTitle,
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                  ),
                  const Icon(
                    Icons.wifi,
                    size: 30,
                  )
                ],
              ),
            ));
          });
          startTime();
          break;
        case InternetStatus.disconnected:
          Future.sync(() {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.white,
              content: Row(
                children: [
                  SizedBox(
                    width: context.width * 0.8,
                    child: const Text(
                      WidgetConstant.noConnectionTitle,
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                  ),
                  const Icon(
                    Icons.wifi_off,
                    size: 30,
                  )
                ],
              ),
            ));
          });
          break;
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    listener.cancel(); // cancel network subscription
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.light,
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage("assets/images/logo.png"))),
      ),
    );
  }
}
