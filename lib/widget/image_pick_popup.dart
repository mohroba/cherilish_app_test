import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/text_style.dart';
import 'helper.dart';
import 'package:cherlish/l10n/app_localizations.dart';



void showImagePickerDialogue(BuildContext context,
    {void Function()? onGalleryTap, void Function()? onCameraTap}) {
  showGeneralDialog(
      barrierColor: Colors.black.withOpacity(0.5),
      transitionBuilder: (context, a1, a2, widget) {
        return Transform.scale(
          scale: a1.value,
          child: Opacity(
            opacity: a1.value,
            child: Dialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              insetPadding: const EdgeInsets.symmetric(horizontal: 10),
              child: StatefulBuilder(builder: (context, setSta) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: onGalleryTap,
                              child: Container(
                                // margin: EdgeInsets.symmetric(horizontal: 20),
                                decoration: BoxDecoration(
                                  border: Border.all(color: kBlack),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    heightGap(20),
                                    Image.asset(
                                      'assets/images/gallery.png',
                                      height: 30,
                                    ),
                                    heightGap(10),
                                    Text(
                                      AppLocalizations.of(context)?.choose_from_gallery ??'Choose From Gallery',
                                      style: kMediumTextStyle.copyWith(
                                          fontSize: 14),
                                    ),
                                    heightGap(20),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          widthGap(20),
                          Expanded(
                            child: GestureDetector(
                              onTap: onCameraTap,
                              child: Container(
                                // margin: EdgeInsets.symmetric(horizontal: 20),
                                decoration: BoxDecoration(
                                  border: Border.all(color: kBlack),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    heightGap(20),
                                    Image.asset(
                                      'assets/images/camera.png',
                                      height: 30,
                                    ),
                                    heightGap(10),
                                    Text(
                                      AppLocalizations.of(context)?.click_from_camera ??'Click From Camera',
                                      style: kMediumTextStyle.copyWith(
                                          fontSize: 14),
                                    ),
                                    heightGap(20),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              }),
            ),
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 200),
      barrierDismissible: true,
      barrierLabel: '',
      context: context,
      pageBuilder: (context, animation1, animation2) {
        return const SizedBox();
      });
}