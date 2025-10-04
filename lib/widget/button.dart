import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/size_gap.dart';
import '../utils/text_style.dart';

class Button extends StatelessWidget {
  final VoidCallback onTap;
  final Color? buttonColor;
  final Color? textColor;
  final bool isOutline;
  final double? topLeft;
  final double? bottomLeft;
  final double? bottomRight;
  final double? topRight;
  final String? buttonText;
  final Color? iconColor;
  final IconData? icon;
  final bool? iconButton;
  final double? width;
  final double? height;
  final double? size;
  final double borderwidth;
  final Color outlineColor;
  final bool hasShadow;

  const Button({
    super.key,
    required this.onTap,
    this.buttonColor = kRedDE,
    required this.buttonText,
    this.isOutline = false,
    this.textColor = kPureWhite,
    this.topRight = 8.0,
    this.topLeft = 8.0,
    this.bottomLeft = 8.0,
    this.bottomRight = 8.0,
    this.iconColor = kPureWhite,
    this.outlineColor = kGray68,
    this.icon,
    this.width,
    this.height = 48.0,
    this.size = 18.0,
    this.iconButton = false,
    this.hasShadow = false,
    this.borderwidth = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: Container(
          height: 48.0,
          width: width,
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          decoration: BoxDecoration(
            boxShadow: hasShadow
                ? [
                    const BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.15),
                      offset: Offset(0, 0),
                      blurRadius: 3,
                      spreadRadius: 0,
                    ),
                  ]
                : null,
            color: buttonColor,
            border: isOutline
                ? Border.all(color: outlineColor, width: borderwidth)
                : Border.all(color: Colors.transparent),
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(topRight!),
              topLeft: Radius.circular(topLeft!),
              bottomLeft: Radius.circular(bottomLeft!),
              bottomRight: Radius.circular(bottomRight!),
            ),
          ),
          child: iconButton == true
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Text(
                        buttonText ?? "",
                        style: kBoldTextStyle.copyWith(
                          fontSize: 18.0,
                          color: kPureWhite,
                        ),
                      ),
                    ),
                    kWidthGap(15),
                    Icon(
                      icon,
                      color: iconColor,
                      size: size,
                    ),
                    kWidthGap(10),
                  ],
                )
              : Center(
                  child: Text(
                    buttonText ?? "",
                    style: kBoldTextStyle.copyWith(
                      fontSize: 18.0,
                      color: textColor,
                    ),
                  ),
                ),
        ));
  }
}
