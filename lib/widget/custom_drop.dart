import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../utils/text_style.dart';

class CustomDropDown extends StatefulWidget {
  final List<String>? items;
  final String? hintText;
  final Color? borderColor;
  final TextEditingController controller;
  final Function(String)? onChanged;
  final bool? showPrefix;

  const CustomDropDown(
      {super.key,
      required this.items,
      required this.hintText,
      required this.controller,
      this.borderColor,
      this.showPrefix = false,
      this.onChanged});

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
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
      height: 45,
      child: CustomDropdown(
        fieldSuffixIcon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: Color(0xFF808089),
          size: 25,
        ),
        borderRadius: BorderRadius.circular(8),
        hintText: widget.hintText,
        hintStyle: kRegularTextStyle.copyWith(
          fontSize: 15.0,
          color: kBlack,
        ),
        selectedStyle: kRegularTextStyle.copyWith(
          fontSize: 15.0,
          color: kBlack,
        ),
        items: widget.items,
        controller: widget.controller,
        onChanged: widget.onChanged,
      ),
    );
  }
}
