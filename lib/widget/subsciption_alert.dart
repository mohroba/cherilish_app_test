import 'package:cherlish/utils/app_images.dart';
import 'package:flutter/material.dart';

Future<void> purchaseSubscription(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
          content: SubscriptionAlert(
        onCancelTap: () {},
        onSubcribeTap: () {},
      ));
    },
  );
}

class SubscriptionAlert extends StatelessWidget {
  final Function onCancelTap;
  final Function onSubcribeTap;
  const SubscriptionAlert(
      {super.key, required this.onCancelTap, required this.onSubcribeTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        children: [Image.asset(oopsImg)],
      ),
    );
  }
}
