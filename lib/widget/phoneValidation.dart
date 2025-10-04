import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import '../utils/app_colors.dart';
import '../utils/text_style.dart';

class PhoneInputField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? Function(String?)? validator;
  final String? prefixText;
  final String? initialCountryCode;
  final String? initialValue;

  final int? maxLines;
  final bool readOnly;
  final bool obscureText;
  final TextCapitalization textCapitalization; // Added textCapitalization
  final TextInputType? keyboardType;
  final Widget? suffix;
  final Widget? prefix;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters; // Added inputFormatters
  void Function(PhoneNumber) onChanged;
  final EdgeInsetsGeometry? contentPadding;

   PhoneInputField({
    super.key,
    required this.controller,
    this.textCapitalization = TextCapitalization.sentences,
    this.keyboardType,
    this.initialCountryCode,
    this.initialValue,
    this.maxLines = 1,
    this.validator,
    this.hintText,
    this.readOnly = false,
    this.obscureText = false,
    this.suffix,
    this.prefix,
    this.onTap,
    required this.onChanged,
    this.contentPadding,
    this.prefixText,
    this.inputFormatters, // Accepts input formatters
  });

  @override
  Widget build(BuildContext context) {
    return  IntlPhoneField(
      countries: const [],
      controller:  controller,
      enabled: true,
      keyboardAppearance: Brightness.light,
      disableAutoFillHints: false,
      showCountryFlag: false,
      flagsButtonPadding: const EdgeInsets.all(8),
      dropdownIconPosition: IconPosition.trailing,
      decoration: InputDecoration(
        iconColor: kBlack,
        hintText: hintText,
        hintStyle: kRegularTextStyle.copyWith(
          fontSize: 14.0,
          color: kGray68,
        ),
        contentPadding: EdgeInsets.zero,
        alignLabelWithHint: false,
        isDense: true,
        enabled: true,
        border:  OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(
              color: kGrayD9,
              width: 1.0,
            )),
        disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(
              color: kGrayD9,
              width: 1.0,
            )),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(
              color: kGrayD9,
              width: 1.0,
            )),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(
              color: kGrayD9,
              width: 1.0,
            )),
        fillColor: kPureWhite,filled: true,
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(
              color: kGrayD9,
              width: 1.0,
            )),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(
              color: kGrayD9,
              width: 1.0,
            )),

      ),
      initialValue: "sv",
      initialCountryCode: "sv",
      onChanged: onChanged
    );
  }
}
