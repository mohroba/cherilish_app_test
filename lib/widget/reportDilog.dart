import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import '../utils/app_colors.dart';
import '../utils/size_gap.dart';
import 'button.dart';

class ReportDialog extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final String? message;
  final TextStyle? style;
  final TextStyle? messageStyle;
  final VoidCallback onTap;
  final VoidCallback cancelOnTap;

  const ReportDialog({
    super.key,
    this.title,
    this.titleWidget,
    this.message,
    this.style,
    this.messageStyle,
    required this.onTap,
    required this.cancelOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 0.0,
      backgroundColor: kWhite,
      title: titleWidget,
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Button(
                isOutline: true,
                buttonColor: kRedFF,
                textColor: kRedDE,
                outlineColor: kRedFF,
                onTap: cancelOnTap,
                buttonText: AppLocalizations.of(context)?.cancel ??"Cancel",
              ),
            ),
            kWidthGap(10),
            Expanded(
              child: Button(
                buttonText:  AppLocalizations.of(context)?.submit ??"Submit",
                isOutline: true,
                buttonColor: kRedDE,
                textColor: kPureWhite,
                outlineColor: kRedDE,
                onTap: onTap,
              ),
            ),

          ],
        ),
      ],

    );
  }
}
