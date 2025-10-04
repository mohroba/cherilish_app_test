// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';


class ListWidget extends StatelessWidget {
  double? kHeight, kWidth;
  int length;
  Widget Function(int index) widget;
  ListWidget(
      {super.key,
      this.kHeight,
      required this.length,
      this.kWidth,
      required this.widget});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
        constraints: BoxConstraints(
            maxHeight: kHeight ?? 190, maxWidth: kWidth ?? MediaQuery.of(context).size.width),
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: List.generate(length, widget),
        ));
  }
}
