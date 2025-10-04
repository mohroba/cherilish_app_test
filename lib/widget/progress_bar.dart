import 'package:cherlish/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Widget progressBar(double progressPercentage) {
  if (progressPercentage > 1) {
    progressPercentage = 1;
  }
  BuildContext context;
  return Consumer<Progress>(
    builder: (context,progress,child) {
      return LinearProgressIndicator(
          value: progress.currentProgress,
          borderRadius: BorderRadius.circular(10),
          color: kRedDE,
          minHeight: 5.0,
          backgroundColor: kRedFB);
    }
  );
}

class Progress extends ChangeNotifier{
  double currentProgress =3/7;


  set setProgresss(double currentProgress){
    this.currentProgress = currentProgress;
    notifyListeners();
  }
}