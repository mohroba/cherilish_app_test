import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';

import '../utils/app_colors.dart';
import 'button.dart';

class UpgradeDialog extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final String? message;
  final TextStyle? style;
  final TextStyle? messageStyle;
  final VoidCallback onTap;

  const UpgradeDialog({
    super.key,
    this.title,
    this.titleWidget,
    this.message,
    this.style,
    this.messageStyle,
    required this.onTap,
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
            /*Expanded(
              child: Button(
                isOutline: true,
                buttonColor: kRedFF,
                textColor: kRedDE,
                outlineColor: kRedFF,
                onTap: () {
                 Navigator.pop(context);
                },
                buttonText:"No",
              ),
            ),
            kWidthGap(10),*/
            Expanded(
              child: Button(
                buttonText: AppLocalizations.of(context)?.upgrade_plan ??
                    "Upgrade Plan",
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
      content: Text(
        textAlign: TextAlign.center,
        message ?? "",
        style: messageStyle,
      ),
    );
  }
}
