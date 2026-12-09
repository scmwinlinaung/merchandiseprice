import 'package:flutter/material.dart';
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

    // Responsive Sizing
    final double fontSize = screenWidth * 0.045;
    final double iconSize = screenWidth * 0.08;
    final double circleAvatarRadius = screenWidth * 0.10;
    final double cardWidth = screenWidth * 0.44;
    final double cardHeight = screenHeight * 0.18;
    final double arrowIconSize = screenWidth * 0.06;
    final double spacing = screenHeight * 0.01;

    return InkWell(
      borderRadius: BorderRadius.circular(15),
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
          case "CBM Official Rate":
            Navigator.pushNamed(context, MerchandisePriceRoute.cbmListing, arguments: id);
            break;
        }
      },
      child: Card(
        elevation: 6,
        margin: const EdgeInsets.all(6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Container(
          width: cardWidth,
          height: cardHeight,
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.025),
          decoration: BoxDecoration(
            color: ColorConstant.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
             boxShadow: [
                                  BoxShadow(
                                    color: ColorConstant.primary.withOpacity(0.1),
                                    blurRadius: 15,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 4,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Responsive, dynamic name handling
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: fontSize,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: spacing),
                    CircleAvatar(
                      radius: circleAvatarRadius,
                      backgroundColor: Colors.white,
                      child: Icon(
                        CategoryConstant.categoryIcons[index],
                        size: iconSize,
                        color: ColorConstant.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: arrowIconSize,
                color: Colors.grey.shade600,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
