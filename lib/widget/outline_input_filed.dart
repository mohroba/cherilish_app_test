import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/app_colors.dart';
import '../utils/text_style.dart';

class OutlineInputField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? Function(String?)? validator;
  final String? prefixText;

  final int? maxLines;
  final bool readOnly;
  final bool obscureText;
  final TextCapitalization textCapitalization; // Added textCapitalization
  final TextInputType? keyboardType;
  final Widget? suffix;
  final Widget? prefix;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters; // Added inputFormatters

  final EdgeInsetsGeometry? contentPadding;

  const OutlineInputField({
    super.key,
    required this.controller,
    this.textCapitalization = TextCapitalization.sentences,
    this.keyboardType,
    this.maxLines = 1,
    this.validator,
    this.hintText,
    this.readOnly = false,
    this.obscureText = false,
    this.suffix,
    this.prefix,
    this.onTap,
    this.contentPadding,
    this.prefixText,
    this.inputFormatters, // Accepts input formatters
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.0,
      padding: const EdgeInsets.all(5.0),
      decoration: BoxDecoration(
        color: kPureWhite,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: kGrayD9,
          width: 1.0,
        ),
      ),
      child: TextFormField(
        validator: validator,
        onTap: onTap,
        controller: controller,
        readOnly: readOnly,
        maxLines: maxLines,
        keyboardType: keyboardType,
        cursorColor: kGray68,
        obscureText: obscureText,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          suffixIcon: suffix,
          prefixText: prefixText,
          prefixIcon: prefix,
          focusColor: kGrayD9,
          contentPadding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10),
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          hintText: hintText,
          hintStyle: kRegularTextStyle.copyWith(
            fontSize: 14.0,
            color: kGray68,
          ),
        ),
      ),
    );
  }
}
