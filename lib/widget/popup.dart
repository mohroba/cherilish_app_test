import 'package:cherlish/widget/button.dart';
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_images.dart';
import '../utils/size_gap.dart';
import '../utils/text_style.dart';
import 'package:cherlish/l10n/app_localizations.dart';
class PopUp extends StatefulWidget {
  const PopUp({super.key});

  @override
  State<PopUp> createState() => _PopUpState();
}

class _PopUpState extends State<PopUp> {
  bool isFaces = false;
  bool isQueen = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: const EdgeInsets.only(right: 10.0, left: 10.0, bottom: 20),
      title: SizedBox(
        height: 565,
        width: MediaQuery.of(context).size.width / 1.2,
        child: Column(
          children: [
            Image.asset(kQues),
            kHeightGap(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 20.0,
                  height: 20.0,
                  child: Checkbox(
                      side: const BorderSide(color: kGray68),
                      activeColor: kRedDE,
                      value: isFaces,
                      onChanged: (value) {
                        isFaces = value!;
                        setState(() {});
                      }),
                ),
                const SizedBox(
                  width: 10.0,
                ),
                FittedBox(
                  child: Text(
                    'Faces',
                    style: kRegularTextStyle.copyWith(
                      fontSize: 14.0,
                      color: kBlack12,
                    ),
                  ),
                ),
              ],
            ),
            kHeightGap(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 20.0,
                  height: 20.0,
                  child: Checkbox(
                      side: const BorderSide(color: kGray68),
                      activeColor: kRedDE,
                      value: isQueen,
                      onChanged: (value) {
                        setState(() {
                          isQueen = value!;
                        });
                      }),
                ),
                const SizedBox(
                  width: 10.0,
                ),
                FittedBox(
                  child: Text(
                    'Queen',
                    style: kRegularTextStyle.copyWith(
                      fontSize: 14.0,
                      color: kBlack12,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Button(
                onTap: () {
                  Navigator.pop(context);
                },
                buttonText: AppLocalizations.of(context)?.save ??"Save")
          ],
        ),
      ),
    );
  }
}
