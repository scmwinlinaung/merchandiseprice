import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';

import '../../../common/routes/route_names.dart';
import '../../../constants/category_constant.dart';
import '../../../constants/color_constant.dart';

class CategoryItem extends StatelessWidget {
  final String name;
  final String id;
  final int index;
  const CategoryItem(
      {super.key, required this.name, required this.index, required this.id});

  @override
  Widget build(BuildContext context) {
    return InkResponse(
        onTap: () {
          switch (name) {
            case "Vegetable":
              Navigator.pushNamed(
                  context, MerchandisePriceRoute.vegetableListing,
                  arguments: id);
              break;
            case "Currency":
              Navigator.pushNamed(
                  context, MerchandisePriceRoute.currencyListing,
                  arguments: id);
              break;
            case "Gold Price":
              Navigator.pushNamed(context, MerchandisePriceRoute.goldListing,
                  arguments: id);
              break;
            case "Petrol And Diseal Price":
              Navigator.pushNamed(
                  context, MerchandisePriceRoute.petrolAndDisealListing,
                  arguments: id);
              break;
          }
        },
        child: Card(
          child: Container(
            margin: const EdgeInsets.all(5),
            width: context.screenWidth * 0.45,
            height: context.screenHeight * 0.2,
            decoration: BoxDecoration(
                color: ColorConstant.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(15)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name.length > 15 ? name.substring(0, 15) : name,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    if (name.length > 15)
                      Text(
                        name.substring(15, name.length),
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                    if (name.length < 15)
                      const SizedBox(
                        height: 20,
                      ),
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      child: Icon(
                        CategoryConstant.categoryIcons[index],
                        size: 40,
                        color: ColorConstant.primary.withOpacity(0.8),
                      ),
                    )
                  ],
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey,
                  size: 30,
                )
              ],
            ),
          ),
        ));
  }
}
