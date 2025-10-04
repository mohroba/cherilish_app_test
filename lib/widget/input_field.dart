import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/text_style.dart';

class InputField extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final IconData? suffixIcon;
  final String? prefixIcon;
  final TextCapitalization textCapitalization;
  final TextInputType? keyboardType;
  final VoidCallback? onTap;
  final bool readOnly;
  final int? maxLines;

  const InputField(
      {super.key,
      required this.controller,
      this.onTap,
      this.maxLines = 1,
      this.readOnly = false,
      this.labelText,
      this.hintText,
      this.suffixIcon,
      this.prefixIcon,
      this.textCapitalization = TextCapitalization.sentences,
      this.keyboardType});

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      onTap: onTap,
      readOnly: readOnly,
      controller: controller,
      textCapitalization: textCapitalization,
      keyboardType: keyboardType,
      style: kRegularTextStyle.copyWith(
        fontSize: 17.0,
        color: kBlack12,
      ),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10.0,
        ),
        labelText: labelText,
        hintText: hintText,
        labelStyle: kRegularTextStyle.copyWith(
          fontSize: 17.0,
          color: kBlack12,
        ),
        suffixIcon: Icon(suffixIcon),
        prefixIcon: prefixIcon != null
            ? Image.asset(
                prefixIcon ?? "",
                scale: 4,
              )
            : null,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: kGray68, width: 1.5),
        ),
      ),
    );
  }
}
