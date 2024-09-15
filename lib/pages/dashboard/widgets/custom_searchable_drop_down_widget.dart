import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/common/extensions/context_extension.dart';

import '../../../constants/color_constant.dart';

class CustomSearchableDropDownWidget extends StatelessWidget {
  final List<String> menus;
  final String value;
  final Function(String?) function;
  const CustomSearchableDropDownWidget(
      {super.key,
      required this.menus,
      required this.value,
      required this.function});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: context.screenWidth * 0.2,
      height: context.screenHeight * 0.1,
      decoration: BoxDecoration(
          color: ColorConstant.primary.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10)),
      child: DropdownSearch<String>(
        dropdownBuilder: customDDBuilder2,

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
  }

  Widget customDDBuilder2(
    BuildContext context,
    String? item,
  ) {
    return customDDBuilder(context, item!, true);
  }

  Widget customDDBuilder(
    BuildContext context,
    String item,
    bool isSelected,
  ) {
    return Center(
      child: Text(
        item,
        textAlign: TextAlign.center,
        style: TextStyle(
            fontSize: 18,
            color: isSelected ? Colors.black : Colors.white,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}
