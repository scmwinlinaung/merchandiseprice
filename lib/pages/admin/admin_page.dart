import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';
import 'package:myanmarmarketprice/models/admin_card_data.dart';
import 'package:myanmarmarketprice/pages/admin/widgets/admin_card.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final textScaler = MediaQuery.textScalerOf(context);
    final double cardFontSize = textScaler.scale(width * 0.045);
    final double titleFontSize = textScaler.scale(width * 0.05);

    final List<AdminCardData> cards = [
      AdminCardData(title: "Market", icon: Icons.store),
      AdminCardData(title: "Location", icon: Icons.location_on),
      AdminCardData(title: "Item", icon: Icons.inventory),
      AdminCardData(title: "Item Price", icon: Icons.attach_money),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Admin ',
          style: TextStyle(fontSize: titleFontSize, color: ColorConstant.light),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: cards.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: width > 600 ? 2 : 1,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 3,
          ),
          itemBuilder: (context, index) {
            final card = cards[index];
            return AdminCard(
              title: card.title,
              icon: card.icon,
              fontSize: cardFontSize,
            );
          },
        ),
      ),
    );
  }
}