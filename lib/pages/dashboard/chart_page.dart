import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myanmarmarketprice/controllers/chart_controller.dart';
import 'package:myanmarmarketprice/pages/dashboard/widgets/custom_searchable_drop_down_widget.dart';
import 'package:myanmarmarketprice/pages/dashboard/widgets/market_searchable_drop_down_widget.dart';

import '../../constants/color_constant.dart';

class ChartPage extends StatelessWidget {
  const ChartPage({super.key});
  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      fontSize: 14,
    );
    String text;
    switch (value.toInt()) {
      case 0:
        text = 'Jan';
        break;
      case 1:
        text = 'Feb';
        break;
      case 2:
        text = 'Mar';
        break;
      case 3:
        text = 'Apr';
        break;
      case 4:
        text = 'May';
        break;
      case 5:
        text = 'Jun';
        break;
      case 6:
        text = 'Jul';
        break;
      case 7:
        text = 'Aug';
        break;
      case 8:
        text = 'Sep';
        break;
      case 9:
        text = 'Oct';
        break;
      case 10:
        text = 'Nov';
        break;
      case 11:
        text = 'Dec';
        break;
      default:
        return Container();
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 4,
      child: Text(text, style: style),
    );
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(fontSize: 14);

    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text(
        '\$ ${value + 0.5}',
        style: style,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ChartController chartController = Get.put(ChartController());
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 10, 10, 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomSearchableDropDownWidget(
                menus: const ["1 year", "6 months", "3 months", "1 month"],
                value: "1 year",
                function: (item) {},
                icon: const Icon(
                  Icons.calendar_month,
                  size: 25,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              GetBuilder<ChartController>(
                  init: chartController,
                  builder: (controller) {
                    if (controller.marketList.isNotEmpty) {
                      return MarketSearchableDropDownWidget(
                        menus: controller.marketList,
                        value: controller.marketList[0],
                        function: (item) async {
                          controller.setMarketId(item!.id);
                          await controller
                              .retrieveItemName(controller.marketId.value);
                        },
                        icon: const Icon(
                          Icons.shopping_basket,
                          size: 25,
                        ),
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  }),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          GetBuilder<ChartController>(
              init: chartController,
              builder: (controller) {
                if (controller.itemNameList.isNotEmpty) {
                  return CustomSearchableDropDownWidget(
                    menus: controller.itemNameList,
                    value: controller.itemNameList[0],
                    function: (item) {},
                    icon: const Icon(
                      Icons.attach_money,
                      size: 25,
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              }),
          const SizedBox(
            height: 20,
          ),
          SizedBox(
            height: context.height * 0.5,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 10,
                right: 18,
                top: 10,
                bottom: 4,
              ),
              child: LineChart(
                LineChartData(
                  lineTouchData: const LineTouchData(enabled: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 4),
                        FlSpot(1, 3.5),
                        FlSpot(2, 4.5),
                        FlSpot(3, 1),
                        FlSpot(4, 4),
                        FlSpot(5, 6),
                        FlSpot(6, 6.5),
                        FlSpot(7, 6),
                        FlSpot(8, 4),
                        FlSpot(9, 6),
                        FlSpot(10, 6),
                        FlSpot(11, 7),
                      ],
                      color: Colors.green,
                      isCurved: false,
                      barWidth: 3,
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            ColorConstant.primary.withOpacity(0.3),
                            ColorConstant.primary.withOpacity(0.5),
                          ],
                        ),
                      ),
                      dotData: FlDotData(show: false),
                    ),
                  ],
                  minY: 0,
                  borderData: FlBorderData(
                    show: false,
                  ),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        getTitlesWidget: bottomTitleWidgets,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: leftTitleWidgets,
                        interval: 1,
                        reservedSize: 36,
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 1,
                    checkToShowHorizontalLine: (double value) {
                      return value == 1 ||
                          value == 6 ||
                          value == 4 ||
                          value == 5;
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
