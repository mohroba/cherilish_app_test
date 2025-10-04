import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

import '../utils/app_images.dart';

Column buildNoDataFoundLayout() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Center(
        child: Lottie.asset(
          kDataNotFound,
        ),
      ),
    ],
  );
}