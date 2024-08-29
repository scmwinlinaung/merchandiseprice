import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/models/market.dart';

import '../../../constants/color_constant.dart';

class MarketSearchableDropDownWidget extends StatelessWidget {
  final List<Market> menus;
  final Market value;
  final Function(Market?) function;
  final Widget icon;
  const MarketSearchableDropDownWidget(
      {super.key,
      required this.menus,
      required this.value,
      required this.function,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: 170,
      height: 70,
      decoration: BoxDecoration(
          color: ColorConstant.primary.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10)),
      child: DropdownSearch<Market>(
        dropdownBuilder: customDDBuilder2,
        dropdownButtonProps: DropdownButtonProps(
          icon: icon,
          alignment: Alignment.center,
        ),
        clearButtonProps: const ClearButtonProps(padding: EdgeInsets.all(0)),
        popupProps: PopupProps.menu(
            fit: FlexFit.loose,
            menuProps: MenuProps(
              borderRadius: BorderRadius.circular(10),
              backgroundColor: ColorConstant.primary.withOpacity(
                  0.8), // Set the background color of the dropdown menu
            ),
            showSearchBox: true,
            searchFieldProps: const TextFieldProps(cursorColor: Colors.white),
            itemBuilder: customDDBuilder,
            showSelectedItems: true),
        selectedItem: value,
        // selectedItem: ref.watch(KycGroupModelStateProvider.instance),
        items: menus,
        compareFn: (i, s) => i == s,

        dropdownDecoratorProps: DropDownDecoratorProps(
          textAlign: TextAlign.center,
          dropdownSearchDecoration: InputDecoration(
            // contentPadding: const EdgeInsets.all(10),
            fillColor: ColorConstant.primary.withOpacity(0.2),
            hintText: "",
          ),
        ),
        onChanged: function,
      ),
    );
    // return DropdownButton<String>(
    //   selectedItemBuilder: (BuildContext context) {
    //     return menus.map<Widget>((String item) {
    //       return Container(
    //         padding: const EdgeInsets.all(5),
    //         color: ColorConstant.primary.withOpacity(0.2),
    //         width: 150,
    //         height: 50,
    //         child: Center(
    //           child: Row(
    //             mainAxisAlignment: MainAxisAlignment.center,
    //             children: [
    //               Text(
    //                 item,
    //                 style: const TextStyle(
    //                   color: Colors.black,
    //                   fontWeight: FontWeight.bold,
    //                 ),
    //               ),
    //               const SizedBox(
    //                 width: 20,
    //               ),
    //               icon
    //             ],
    //           ),
    //         ),
    //       );
    //     }).toList();
    //   },
    //   icon: const SizedBox.shrink(),
    //   borderRadius: BorderRadius.circular(10),
    //   dropdownColor: ColorConstant.primary.withOpacity(0.8),
    //   items: menus.map((String item) {
    //     return DropdownMenuItem<String>(
    //       value: item,
    //       child: Center(
    //         child: Text(item,
    //             style: const TextStyle(
    //                 fontSize: 18,
    //                 fontWeight: FontWeight.bold,
    //                 color: Colors.white)),
    //       ),
    //     );
    //   }).toList(),
    //   style: const TextStyle(
    //       fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
    //   value: value,
    //   onChanged: (_) {},
    // );
  }

  Widget customDDBuilder2(
    BuildContext context,
    Market? item,
  ) {
    return customDDBuilder(context, item!, true);
  }

  Widget customDDBuilder(
    BuildContext context,
    Market item,
    bool isSelected,
  ) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          item.name,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 18,
              color: isSelected ? Colors.black : Colors.white,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
        ),
      ),
    );
  }
}
