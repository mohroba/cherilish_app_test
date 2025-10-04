import 'package:cherlish/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../utils/app_colors.dart';

void showLoader(BuildContext context) {
  // Completer<void> completer = Completer<void>();
  showDialog(
    useSafeArea: true,
    barrierColor: kTransparent.withOpacity(0.5),
    barrierDismissible: false,
    context: context,
    builder: (context) {
      // print("completed value ${completer.isCompleted}");
      // Timer(const Duration(seconds: 5), () {
      //   try {
      //     if (!completer.isCompleted) {
      //       Navigator.of(context).pop();
      //       completer.complete(); // Complete the timer
      //     }
      //   } catch (e) {}
      // });
      return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: SizedBox(
          height: 50,
          width: 50,
          child: Center(
            child: Lottie.asset(kNoData, width: 250, height: 250),
          ),
        ),
      );
    },
  ).then((value) {
    // completer.complete();
  });
}
