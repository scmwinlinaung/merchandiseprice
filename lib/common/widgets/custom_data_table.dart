import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import 'package:myanmarmarketprice/common/utils/date_formation.dart';
import '../../constants/color_constant.dart';
import '../../models/item.dart';

class CustomDataTable extends StatelessWidget {
  final List<String> headers;
  final List<Item> items;
  final String unit;
  const CustomDataTable(
      {super.key,
      required this.headers,
      required this.items,
      required this.unit});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
          color: Colors.grey.withOpacity(0.5),
          width: context.screenWidth,
          height: context.screenHeight * 0.05,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (var j = 0; j < headers.length; j++) ...[
              SizedBox(
                width: context.screenWidth * 0.22,
                child: Center(
                  child: Text(headers[j],
                      style: Theme.of(context).textTheme.bodyMedium),
                ),
              ),
            ]
          ])),
      Column(children: [
        for (var j = 0; j < items.length; j++) ...[
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
                 color: j % 2 == 0
                ? ColorConstant.primary.withOpacity(0.2)
                : Colors.transparent,
                ),
                
            width: context.screenWidth,
            height: context.screenHeight * 0.05,
         
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              SizedBox(
                width: context.screenWidth * 0.22,
                child: Center(
                  child: Text(
                      DateFormation()
                          .convert24HourFormatTo12Hour(items[j].time.toString().split(" ")[1].split(".")[0]),
                      style: Theme.of(context).textTheme.bodyMedium),
                ),
              ),
              SizedBox(
                width: context.screenWidth * 0.22,
                child: Center(
                    child: Text(unit,
                        style: Theme.of(context).textTheme.bodyMedium)),
              ),
              SizedBox(
                width: context.screenWidth * 0.22,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(items[j].buyPrice.toString(),
                        style: Theme.of(context).textTheme.bodyMedium),
                    items[j].status == Status.UP
                        ? const Icon(
                            Icons.arrow_upward,
                            color: ColorConstant.primary,
                            size: 25,
                          )
                        : const Icon(Icons.arrow_downward,
                            color: ColorConstant.danger, size: 25)
                  ],
                ),
              ),
              SizedBox(
                width: context.screenWidth * 0.22,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(items[j].sellPrice.toString(),
                        style: Theme.of(context).textTheme.bodyMedium),
                    items[j].status == Status.UP
                        ? const Icon(
                            Icons.arrow_upward,
                            color: ColorConstant.primary,
                            size: 25,
                          )
                        : const Icon(Icons.arrow_downward,
                            color: ColorConstant.danger, size: 25)
                  ],
                ),
              )
            ]),
          ),
        ]
      ])
    ]);
  }
}
