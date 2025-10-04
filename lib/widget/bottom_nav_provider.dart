import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BottomNavProvider extends ChangeNotifier {
  bool likeAnimation = false;

  Future<void> showAnimation({required bool show}) async {
    likeAnimation = show;
    notifyListeners();
  }

/*  Future<void> showAnimation({required bool show}) async {
    likeAnimation = show;
    showGeneralDialog(
      context: navigator.currentContext!,
      barrierColor: kPureWhite,
      barrierDismissible: false,
      barrierLabel: 'Dialog',
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, __, ___) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.zero,
          elevation: 0,
          title: Column(
            children: <Widget>[
              Lottie.asset(kLikeAnimation),
              heightGap(10.0),
            ],
          ),
        );
      },
    );

    notifyListeners();
  }*/
}
