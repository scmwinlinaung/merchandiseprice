import 'dart:async';

import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/pages/category/category_page.dart';
//import 'package:myanmarmarketprice/pages/chart/chart_page.dart';
import 'package:myanmarmarketprice/pages/converter/converter_page.dart';
import '../../constants/color_constant.dart';
import '../../constants/widget_constant.dart';
import 'widgets/custom_bottom_navigation_bar.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({Key? key}) : super(key: key);

  @override
  DashboardState createState() => DashboardState();
}

class DashboardState extends State<Dashboard> {
  List<CustomBottomNavigationItem> tabs = [];
  final searchController = TextEditingController();
  List<dynamic> children = [
    //const ChartPage(),
    const CategoryPage(),
    const ConverterPage()
  ];
  int index = 0;
  late StreamSubscription<InternetStatus> listener;

  @override
  void initState() {
    super.initState();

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
                    width: context.screenWidth * 0.8,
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

          break;
        case InternetStatus.disconnected:
          Future.sync(() {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.white,
              content: Row(
                children: [
                  SizedBox(
                    width: context.screenWidth * 0.8,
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
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {});

    setState(() {
      tabs = [
        //CustomBottomNavigationItem(
        //    icon: Icons.bar_chart_outlined,
        //    label: 'Graph',
        //    color: ColorConstant.primary),
        CustomBottomNavigationItem(
            icon: Icons.auto_awesome_mosaic_outlined,
            label: 'Menu',
            color: ColorConstant.primary),
        CustomBottomNavigationItem(
            icon: Icons.swap_horiz_outlined,
            label: 'Exchange',
            color: ColorConstant.primary)
      ];
    });
  }

  @override
  void dispose() {
    listener.cancel(); // cancel network subscription
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          elevation: 0,
          toolbarOpacity: 0,
          bottomOpacity: 0,
          backgroundColor: ColorConstant.light,
          automaticallyImplyLeading: false),
      backgroundColor: ColorConstant.light,
      body: children[index],
      bottomNavigationBar: CustomBottomNavigationBar(
          children: tabs,
          currentIndex: index,
          onChange: (i) {
            setState(() {
              index = i;
            });
          }),
    );
  }
}
