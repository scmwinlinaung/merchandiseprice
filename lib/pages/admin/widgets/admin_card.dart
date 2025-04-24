
import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/common/routes/route_names.dart';

class AdminCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final double fontSize;

  const AdminCard({
    Key? key,
    required this.title,
    required this.icon,
    required this.fontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
           switch (title) {
             case "Market":
               break;
             case "Location":
               break;
             case "Item":
               Navigator.pushNamed(context, MerchandisePriceRoute.createItem);
               break;
              case "Item Price":
               Navigator.pushNamed(context, MerchandisePriceRoute.createItemPrice);
               break;
             default:
           }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(icon, size: fontSize * 1.5),
              const SizedBox(width: 16),
              Text(
                title,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}