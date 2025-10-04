
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/size_gap.dart';

class NearByDialog extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final String? message;
  final TextStyle? style;
  final TextStyle? messageStyle;
  final VoidCallback onTap;
  final VoidCallback cancelOnTap;

  const NearByDialog({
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
      title: titleWidget,
      actions: [
        Row(
          // mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: onTap,
              child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 5.0),
                  decoration: const BoxDecoration(color: kPureWhite,shape: BoxShape.circle,boxShadow: [
                    BoxShadow(color: kGrayD9,blurRadius: 5,spreadRadius: 2.0)
                  ]),
                  child: const Icon(Icons.close,color: kOrange,)),
            ),
            kWidthGap(20),
            InkWell(
              onTap: cancelOnTap,
              child: Container(
                padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 5.0),
                  decoration: const BoxDecoration(color: kRedDE,shape: BoxShape.circle,),
                  child: const Icon(Icons.favorite,color: kPureWhite,)),
            ),

          ],
        ),
      ],

    );
  }
}