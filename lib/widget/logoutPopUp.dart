import 'package:cherlish/view/Auth/login_view.dart';
import 'package:flutter/material.dart';
import '../Netowork Service/local_service/local_config.dart';
import '../main.dart';
import '../utils/app_colors.dart';
import '../utils/size_gap.dart';
import 'button.dart';
import 'package:cherlish/l10n/app_localizations.dart';

class LogoutDialog extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final String? message;
  final TextStyle? style;
  final TextStyle? messageStyle;
  final VoidCallback onTap;

  const LogoutDialog({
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
            Expanded(
              child: Button(
                isOutline: true,
                buttonColor: kRedFF,
                textColor: kRedDE,
                outlineColor: kRedFF,
                onTap: () {
                  sp!.getBool(LocalConfig.isLogin) == true
                      ? Navigator.pop(context)
                      : Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LoginView()));
                },
                buttonText: sp!.getBool(LocalConfig.isLogin) == true
                    ? AppLocalizations.of(context)?.no ?? "No"
                    : AppLocalizations.of(context)?.login ?? "Login",
              ),
            ),
            kWidthGap(10),
            Expanded(
              child: Button(
                buttonText: sp!.getBool(LocalConfig.isLogin) == true
                    ? AppLocalizations.of(context)?.yes ?? "Yes"
                    : AppLocalizations.of(context)?.sign_up ?? "SignUp",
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
