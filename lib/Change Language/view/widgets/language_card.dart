import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:flutter/material.dart';

class LanguageCard extends StatefulWidget {

  String image;
  String name;
  Color color1;
  Color color2;
  String languageName;
   final String? languageCode;
  VoidCallback? onTap;
  String? selectedLanguageCode;
  bool isSelected = false;

  LanguageCard(
      {super.key,
      this.onTap,
         this.languageCode,
        required this.name,required this.languageName,required this.color1,required this.color2,required this.image,
      this.selectedLanguageCode,
      this.isSelected = false,
     });

  @override
  State<LanguageCard> createState() => _LanguageCardState();
}

class _LanguageCardState extends State<LanguageCard> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        width: 120,
        padding: const EdgeInsets.only(left: 15, right: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              widget.color1.withOpacity(0.2),
              widget.color2.withOpacity(0.5),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  maxRadius: 22,
                  backgroundImage: NetworkImage(
                    widget.image.toString(),
                  ),
                ),
                Container(
                  height: 15,
                  width: 15,
                  decoration: BoxDecoration(
                    color: kGrayA7.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Visibility(
                    visible: widget.isSelected,
                    child: Center(
                      child: Container(
                        height: 15,
                        width: 15,
                        decoration: const BoxDecoration(
                          color: kBlack,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5, bottom: 5),
              child: Text(
                widget.languageName.toString(),
                style: kMediumTextStyle.copyWith(color: kBlack),
              ),
            ),
            Text(
              widget.name.toString(),
              style: kMediumTextStyle.copyWith(color: kBlack),
            ),
          ],
        ),
      ),
    );
  }
}

