import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';
import '../../../common/routes/route_names.dart';
import '../../../constants/category_constant.dart';
import '../../../constants/color_constant.dart';

class CategoryItem extends StatelessWidget {
  final String name;
  final String id;
  final int index;

  const CategoryItem({
    super.key,
    required this.name,
    required this.index,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final double fontSize = screenWidth * 0.045;
    final double iconSize = screenWidth * 0.09;
    final double circleAvatarRadius = screenWidth * 0.10;
    final double cardWidth = screenWidth * 0.43;
    final double cardHeight = screenHeight * 0.18;
    final double arrowIconSize = screenWidth * 0.07;

    return InkWell(
      onTap: () {
        switch (name) {
          case "Vegetable":
            Navigator.pushNamed(context, MerchandisePriceRoute.vegetableListing, arguments: id);
            break;
          case "Currency":
            Navigator.pushNamed(context, MerchandisePriceRoute.currencyListing, arguments: id);
            break;
          case "Gold Price":
            Navigator.pushNamed(context, MerchandisePriceRoute.goldListing, arguments: id);
            break;
          case "Petrol And Diseal Price":
            Navigator.pushNamed(context, MerchandisePriceRoute.petrolAndDisealListing, arguments: id);
            break;
        }
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          width: cardWidth,
          height: cardHeight,
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
          decoration: BoxDecoration(
            color: ColorConstant.primary.withOpacity(0.15),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Flexible(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name.length > 15 ? name.substring(0, 15) : name,
                      style: TextStyle(
                        fontSize: fontSize,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    if (name.length > 15)
                      Text(
                        name.substring(15),
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    if (name.length <= 15)
                      SizedBox(height: screenHeight * 0.01),
                    SizedBox(height: screenHeight * 0.01),
                    CircleAvatar(
                      radius: circleAvatarRadius,
                      backgroundColor: Colors.white,
                      child: Icon(
                        CategoryConstant.categoryIcons[index],
                        size: iconSize,
                        color: ColorConstant.primary.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: arrowIconSize,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
