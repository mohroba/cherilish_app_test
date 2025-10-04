import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/view/language/language_view.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:lottie/lottie.dart';

import '../../utils/app_images.dart';
import '../../widget/bottom_nav.dart';

class ThankYouView extends StatefulWidget {
  String? comeTo;

  ThankYouView({super.key, this.comeTo});

  @override
  State<ThankYouView> createState() => _ThankYouViewState();
}

class _ThankYouViewState extends State<ThankYouView> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      widget.comeTo == "Profile"
          ? Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const BottomBarScreen()),
              (route) => false)
          : Navigator.push(context,
              MaterialPageRoute(builder: (context) => const LanguageView()));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: kRedDE,
          title: Text(
              AppLocalizations.of(context)?.payment_done ?? "Payment Done"),
        ),
        backgroundColor: kBackground,
        body: Center(
            child: Lottie.asset(
          kThankYouLottie,
        )),
      ),
    );
  }
}
