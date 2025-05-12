import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';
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
      // Header Row
      Container(
        color: Colors.grey.withOpacity(0.5),
        width: context.screenWidth,
        height: context.screenHeight * 0.05,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var j = 0; j < headers.length; j++) ...[
              // Each header column is flexible
              Flexible(
                child: Center(
                  child: Text(
                    headers[j],
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(fontSize: context.textScaleFactor * 14,   color: Colors.black,),
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
      // Data Rows
      Column(
        children: [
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Time Column
                  Flexible(
                    child: Center(
                      child: Text(
                        DateFormation().convert24HourFormatTo12Hour(
                          items[j].time.toString().split(" ")[1].split(".")[0],
                        ),
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(fontSize: context.textScaleFactor * 14,  color: Colors.black,),
                      ),
                    ),
                  ),
                  // Unit Column
                  Flexible(
                    child: Center(
                      child: Text(unit,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(fontSize: context.textScaleFactor * 14,   color: Colors.black,)),
                    ),
                  ),
                  // Buy Price and Status Column
                  Flexible(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          items[j].buyPrice.toString(),
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(fontSize: context.textScaleFactor * 14,  color: Colors.black,),
                        ),
                        if (items[j].status == Status.UP)
                          const Icon(
                            Icons.arrow_upward,
                            color: ColorConstant.primary,
                            size: 25,
                          )
                        else if (items[j].status == Status.DOWN)
                          const Icon(
                            Icons.arrow_downward,
                            color: ColorConstant.danger,
                            size: 25,
                          )
                        else
                          const Icon(
                            Icons.remove_circle,
                            color: Colors.grey,
                            size: 25,
                          )
                      ],
                    ),
                  ),
                  // Sell Price and Status Column
                  Flexible(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          items[j].sellPrice.toString(),
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(fontSize: context.textScaleFactor * 14,   color: Colors.black,),
                        ),
                        if (items[j].status == Status.UP)
                          const Icon(
                            Icons.arrow_upward,
                            color: ColorConstant.primary,
                            size: 25,
                          )
                        else if (items[j].status == Status.DOWN)
                          const Icon(
                            Icons.arrow_downward,
                            color: ColorConstant.danger,
                            size: 25,
                          )
                        else
                          const Icon(
                            Icons.remove_circle,
                            color: Colors.grey,
                            size: 25,
                          )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ]
        ],
      ),
    ]);
  }
}
