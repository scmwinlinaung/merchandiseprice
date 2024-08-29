import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 100,
      child: Center(
        child: CircularProgressIndicator(
          color: ColorConstant.primary,
        ),
      ),
    );
  }
}
