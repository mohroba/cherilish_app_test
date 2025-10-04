import 'dart:developer';

import 'package:cherlish/Response%20Model/AuthModel/UploadNativeLanguageModel.dart';
import 'package:cherlish/Response%20Model/NativeLanguageModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/view/Subscription/subscription_view.dart';
import 'package:cherlish/widget/bottom_nav.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../function/location.dart';
import '../../main.dart';
import '../../widget/loader.dart';

class LanguageView extends StatefulWidget {
  const LanguageView({super.key});

  @override
  State<LanguageView> createState() => _LanguageViewState();
}

class _LanguageViewState extends State<LanguageView> {
  // Todo : ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Native Language Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  List<String> language = [];

  NativeLanguageModel? nativeLanguageModel;

  // Todo : ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤Language Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  int currentIndex = 1;

  UploadNativeLanguageModel? uploadNativeLanguageModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: kRedDE,
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              widthGap(10.0),
              Text(AppLocalizations.of(context)?.language ?? "Language"),
            ],
          ),
        ),
        backgroundColor: kBackground,
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Text(
                AppLocalizations.of(context)?.what_is_your_native_language ??
                    "What is your native language?",
                style:
                    kRegularTextStyle.copyWith(color: kRedDE, fontSize: 24.0),
              ),
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: nativeLanguageModel?.data?.data?.length ?? 0,
                  itemBuilder: (context, index) {
                    var languageData = nativeLanguageModel?.data?.data?[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (languageData?.isActive == true) {
                            languageData?.isActive = false;
                            if (languageData?.id != null) {
                              language.add(languageData?.id ?? "");
                              log("selectedInterest->>>>>>>>>>>>$language");
                            }
                          } else {
                            languageData?.isActive = true;
                            if (languageData?.id != null) {
                              language.remove(languageData?.id.toString());
                            }
                          }
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 10.0),
                        padding: const EdgeInsets.all(10.0),
                        decoration: BoxDecoration(
                          color: languageData?.isActive == false
                              ? kRedDE
                              : kPureWhite,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(
                            color: languageData?.isActive == false
                                ? kRedDE
                                : kGrayD9,
                            width: 2.0,
                          ),
                        ),
                        child: Text(
                          textAlign: TextAlign.center,
                          languageData?.name ?? "",
                          style: kRegularTextStyle.copyWith(
                            fontSize: 14,
                            color: languageData?.isActive == false
                                ? kPureWhite
                                : kBlack12,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              heightGap(60.0),
            ],
          ),
        ),
        bottomSheet: Container(
          color: kBackground,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Button(
              onTap: () {
                log("Hello");
                languageApi();
              },
              buttonText: AppLocalizations.of(context)?.save ?? "Save"),
        ),
      ),
    );
  }

  Future<void> callNativeLanguageApi() async {
    Map<String, dynamic> jsonData = {};
    showLoader(navigator.currentContext!);
    await apiProvider.callNativeLanguageApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        nativeLanguageModel = response;
        setState(() {});
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  @override
  void initState() {
    context.read<MapController>().getLocation().then((value) {
      context.read<MapController>().popGetLocation();
    });
    super.initState();
    Future.delayed(Duration.zero, () async {
      await callNativeLanguageApi();
    });
  }

  Future<void> languageApi() async {
    Map<String, dynamic> jsonData = {
      "language": language,
    };
    // showLoader(context);
    await apiProvider.callUploadNativeLanguageApi(jsonData).then((response) {
      // Navigator.pop(context);
      if (response.success == true) {
        uploadNativeLanguageModel = response;

        print(
            "gender data is ${uploadNativeLanguageModel?.data?.gender?.name}");
// Navigator.pushAndRemoveUntil(
//                                     navigator.currentContext!,
//                                     MaterialPageRoute(
//                                         builder: (context) =>
//                                             const BottomBarScreen()),
//                                     (route) => false);
        setState(() {
          sp?.getString(LocalConfig.token);
          sp?.putBool(LocalConfig.isLogin, true);
        });

        print(
            "langauge id _ >> ${uploadNativeLanguageModel?.data?.gender?.name ?? ""}");
        print(
            "langauge id _ >> ${uploadNativeLanguageModel?.data?.gender?.id ?? ""}");

        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  (uploadNativeLanguageModel?.data?.gender?.id ?? "")
                              .toLowerCase() !=
                          "65644370112e13f8cc5cdbb1".toLowerCase()
                      ? SubscriptionView(
                          showBack: false,
                        )
                      : const BottomBarScreen(),
            ),
            (route) => false);
      } else if (response.success == false) {}
    });

    return;
  }
}
