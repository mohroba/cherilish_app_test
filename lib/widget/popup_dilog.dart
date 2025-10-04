import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:lottie/lottie.dart';





const kError = Color(0xffFFEDED);
const kErrorButton = Color(0xffFF5252);
const kSuccess = Color(0xffF0FDF7);
//const kSuccessButton = Color(0xff69F0AE);
const kSuccessButton = Color(0xff00CA71);
const kInfo = Color(0xffECF3FF);
const kInfoButton = Color(0xff448AFF);
const kWarning = Color(0xffFFFFE5);
const kWarningButton = Color(0xffFFEB3B);

const kWhite = Color(0xffFFFFFF);
const kBlack = Color(0xff000000);
const kLighterBlack = Color(0xff3D3D3D);


enum PopupType {
  error,
  info,
  success,
  warning,
  noInternet,
  confirmation,
}

class PopUp extends StatelessWidget {
  final VoidCallback onTap;
  final String message;
  final PopupType popupType;

  const PopUp({
    super.key,
    required this.onTap,
    required this.message,
    required this.popupType,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
      child: AlertDialog(
        contentPadding: EdgeInsets.zero,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
        content: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 150.0,
              width: double.infinity,
              decoration: BoxDecoration(
                color: popupType == PopupType.error
                    ? kError
                    : popupType == PopupType.info
                    ? kInfo
                    : popupType == PopupType.warning
                    ? kWarning
                    : popupType == PopupType.success
                    ? kSuccess
                    : kError,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(popupType == PopupType.error
                      ? 40.0
                      : popupType == PopupType.info
                      ? 30
                      : 10.0),
                  child: Lottie.asset(
                    popupType == PopupType.error
                        ? 'assets/error.json'
                        : popupType == PopupType.info
                        ? 'assets/info.json'
                        : popupType == PopupType.warning
                        ? 'assets/warning.json'
                        : popupType == PopupType.success
                        ? 'assets/success.json'
                        : popupType == PopupType.noInternet
                        ? 'assets/noInternet.json'
                        : 'assets/error.json',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 20.0,
            ),
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
              child: Text(
                message,
                maxLines: 3,
                style: const TextStyle(
                  fontSize: 14.0,
                  color: kBlack,
                ),
              ),
            ),
            const SizedBox(
              height: 20.0,
            ),
            GestureDetector(
              onTap: onTap,
              child: Container(
                height: 35.0,
                width: 90.0,
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.only(bottom: 15.0),
                decoration: BoxDecoration(
                  color: popupType == PopupType.error
                      ? kErrorButton
                      : popupType == PopupType.info
                      ? kInfoButton
                      : popupType == PopupType.warning
                      ? kWarningButton
                      : popupType == PopupType.success
                      ? kSuccessButton
                      : kErrorButton,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'OK',
                  style: TextStyle(
                    fontSize: 16.0,
                    color: kWhite,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondPopUp extends StatelessWidget {
  final VoidCallback okTapHandler;
  final VoidCallback cancelTapHandler;
  final String message;
  final PopupType popupType;
  final String title;

  const SecondPopUp({
    super.key,
    required this.okTapHandler,
    required this.cancelTapHandler,
    required this.message,
    required this.popupType,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
      child: AlertDialog(
        contentPadding: const EdgeInsets.only(top:10.0,left: 15.0,right: 15.0,bottom: 10.0),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(100.0),
            bottomLeft: Radius.circular(100.0),
            topRight: Radius.circular(10.0),
            bottomRight: Radius.circular(10.0),
          ),
        ),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          //mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(0.0),
              child: CircleAvatar(
                radius: 50.0,
                backgroundColor:  kError,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Lottie.asset(
                    'assets/confirmation.json',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10.0,),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 25.0,
                        color: kBlack),
                  ),
                  const SizedBox(height: 5.0,),
                  Text(
                    message,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14.0,
                        color: kLighterBlack),
                  ),
                  const SizedBox(height: 15.0,),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: cancelTapHandler,
                          child: Container(
                            decoration: BoxDecoration(
                              color: kErrorButton,
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            alignment: Alignment.center,
                            child:  Padding(
                              padding:  const EdgeInsets.symmetric(vertical: 5.0),
                              child:  Text(
                                AppLocalizations.of(context)?.no ??'No',
                                style: const TextStyle(
                                  fontSize: 16.0,
                                  color: kWhite,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10.0,),
                      Expanded(
                        child: GestureDetector(
                          onTap: okTapHandler,
                          child: Container(
                            decoration: BoxDecoration(
                              color: kSuccessButton,
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            alignment: Alignment.center,
                            child:  Padding(
                              padding:  const EdgeInsets.symmetric(vertical: 5.0),
                              child:  Text(
                                AppLocalizations.of(context)?.yes ??'Yes',
                                style: const TextStyle(
                                  fontSize: 16.0,
                                  color: kWhite,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}