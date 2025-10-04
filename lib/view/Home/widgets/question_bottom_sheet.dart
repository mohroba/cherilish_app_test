import 'package:flutter/material.dart';

Future<void> showCustomSheet(BuildContext ctx, Widget child) {
  return showModalBottomSheet<void>(
    context: ctx,
    showDragHandle: false,
    useSafeArea: true,
    backgroundColor: Colors.white,
    isScrollControlled: false,
    isDismissible: false,
    enableDrag: false,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
      topLeft: Radius.circular(30),
      topRight: Radius.circular(30),
    )),
    builder: (BuildContext context) {
      return Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: SizedBox(width: MediaQuery.of(context).size.width, child: child),
      );
    },
  );
}

class QuestionViewBottomSheet extends StatefulWidget {
  const QuestionViewBottomSheet({super.key});

  @override
  State<QuestionViewBottomSheet> createState() =>
      _QuestionViewBottomSheetState();
}

class _QuestionViewBottomSheetState extends State<QuestionViewBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return const Column();
  }
}
