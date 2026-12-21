import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/pages/category/category_page.dart';
//import 'package:myanmarmarketprice/pages/chart/chart_page.dart';
import 'package:myanmarmarketprice/pages/converter/converter_page.dart';
import '../../constants/color_constant.dart';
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

  @override
  void initState() {
    super.initState();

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
Widget build(BuildContext context) {
  final screenHeight = context.screenHeight;
  final screenWidth = context.screenWidth;

  return Scaffold(
    //backgroundColor: Colors.transparent,
    body: Stack(
      children: [
        // Grey background (behind everything)
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: screenHeight * 0.6,
            width: screenWidth,
            decoration:const BoxDecoration(
              color: ColorConstant.light,
              borderRadius:  BorderRadius.only(
                topRight: Radius.circular(40),

              ),
            ),
          ),
        ),
        // Green top background with bottom-left corner radius
        Align(
          alignment: Alignment.topCenter,
          child: Container(
            height: screenHeight * 0.4,
            width: screenWidth,
            decoration:const BoxDecoration(
              color: ColorConstant.primary,
              borderRadius:  BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40)
              ),
            ),
          ),
        ),

        // Page content
        Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 30),
                child: children[index],
              ),
            ),
          ],
        ),
      ],
    ),

    bottomNavigationBar: CustomBottomNavigationBar(
      children: tabs,
      currentIndex: index,
      onChange: (i) {
        setState(() {
          index = i;
        });
      },
    ),
  );
}

}
