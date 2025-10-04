import 'package:flutter/material.dart';

class CustomProgressIndicator extends StatelessWidget {
  final bool isSelected;
  const CustomProgressIndicator({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      minHeight: 6,
      backgroundColor: const Color(0xffCCCCCC),
      value: isSelected ? 1 : 0.0,
      borderRadius: BorderRadius.circular(10),
      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xffDE3249)),
    );
  }
}
