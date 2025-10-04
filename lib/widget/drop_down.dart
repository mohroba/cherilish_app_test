import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/text_style.dart';

class BuildDropDown extends StatelessWidget {
  final dynamic selectedValue;
  final List<dynamic> items;
  final String hintText;
  final IconData? icon;
  final void Function(dynamic)? onChanged;

  const BuildDropDown(
      {super.key,
      required this.hintText,
      required this.selectedValue,
      required this.items,
      this.icon,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        color: kPureWhite,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(
            color: kGrayD9,
            width: 1.0,
          )),
      child: DropdownButton(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        key: UniqueKey(),
        value: selectedValue,
        isExpanded: true,
        underline: Container(),
        style: kRegularTextStyle.copyWith(
          fontSize: 17.0,
          color: kBlack,
        ),
        icon: Icon(
          icon,
          color: kBlack12,
        ),
        hint: Text(
          hintText,
          style: kRegularTextStyle.copyWith(
            fontSize: 13.0,
            color: kGray68,
          ),
        ),
        isDense: true,
        onChanged: onChanged,
        items: items
            .map(
              (e) => DropdownMenuItem(
                key: UniqueKey(),
                value: e,
                child: Text(
                    e is String ?  e.toString() : e.title.toString(),
                  style: kRegularTextStyle.copyWith(
                    fontSize: 17.0,
                    color: kBlack,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
