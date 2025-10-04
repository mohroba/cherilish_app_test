import 'dart:developer';

import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/Response%20Model/InterestModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/view/Auth/upload_photo_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../Response Model/AuthModel/IntersetsSendModel.dart';
import '../../Response Model/InterestUploadModel.dart';
import '../../main.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/bottom_nav.dart';
import '../../widget/loader.dart';
import '../../widget/progress_bar.dart';

class YourInterestsView extends StatefulWidget {
  String whereComeTo;
  YourInterestsView({super.key, required this.whereComeTo});

  @override
  State<YourInterestsView> createState() => _YourInterestsViewState();
}

class _YourInterestsViewState extends State<YourInterestsView> {
  // Todo ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤  interest Api Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  InterestModel? interestModel;

  InterestUploadModel? interestUploadModel;
  List<String>? interests = [];
  // Todo ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤   Update Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  IntersetsSendModel? intersetsSendModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Scaffold(
        backgroundColor: kBackground,
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.only(right: 24.0, left: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(
                        kBackLogo,
                        scale: 5,
                      ),
                    ),
                    const Spacer(),
                    Image.asset(
                      kAppRedLogo,
                      scale: 6,
                    ),
                    const Spacer(),
                  ],
                ),
                widget.whereComeTo == "Personal Info View"
                    ? const SizedBox()
                    : RichText(
                        text: TextSpan(
                            text: "6",
                            style: kRegularTextStyle.copyWith(
                                color: kRedDE, fontSize: 20),
                            children: [
                              TextSpan(
                                  text: "/7",
                                  style: kRegularTextStyle.copyWith(
                                      color: kBlack12, fontSize: 20))
                            ]),
                      ),
                kHeightGap(16.0),
                widget.whereComeTo == "Personal Info View"
                    ? const SizedBox()
                    : progressBar(0.8),
                kHeightGap(20.0),
                Text(
                    AppLocalizations.of(context)?.your_interests ??
                        "Your Interests",
                    style: kRegularTextStyle.copyWith(
                        fontSize: 24, color: kRedDE)),
                kHeightGap(10.0),
                GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 0.0,
                      // mainAxisExtent: .0,
                      crossAxisSpacing: 15.0,
                      childAspectRatio: 2.5),
                  itemCount: interestModel?.data?.data?.length ?? 0,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    var interestData = interestModel?.data?.data?[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (interestData?.isActive == true) {
                            interestData?.isActive = false;
                            if (interestData?.id != null) {
                              interests?.add(interestData?.id ?? "");
                              log("selectedInterest->>>>>>>>>>>>$interests");
                            }
                          } else {
                            interestData?.isActive = true;
                            if (interestData?.id != null) {
                              interests?.remove(interestData?.id.toString());
                            }
                          }
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 10.0),
                        decoration: BoxDecoration(
                          color: interestData?.isActive == false
                              ? kRedDE
                              : kPureWhite,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(
                            color: interestData?.isActive == false
                                ? kRedDE
                                : kGrayD9,
                            width: 2.0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.network(
                              errorBuilder: (context, error, stackTrace) {
                                return const SizedBox(); // Replace with an error placeholder widget if needed
                              },
                              "${ApiConfig.imageUrl}${interestData?.icon ?? " "}",
                              scale: 3.5,
                              color: interestData?.isActive == false
                                  ? kPureWhite
                                  : kRedDE,
                            ),
                            kWidthGap(8.0),
                            Flexible(
                              child: Text(
                                interestData?.name ?? "",
                                style: kRegularTextStyle.copyWith(
                                    color: interestData?.isActive == false
                                        ? kPureWhite
                                        : kBlack12,
                                    fontSize: 16,
                                    overflow: TextOverflow.ellipsis),
                                maxLines: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                kHeightGap(100.0),
              ],
            ),
          ),
        ),
        bottomSheet: Container(
          color: kBackground,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          // height: 50,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Button(
                  onTap: () async {
                    await calInterestsSendApi();
                  },
                  buttonText: AppLocalizations.of(context)?.next ?? "Next"),
              kHeightGap(16.0),
              Center(
                child: GestureDetector(
                  onTap: () {
                    widget.whereComeTo == "Personal Info View"
                        ? Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const BottomBarScreen()),
                            (route) => false)
                        : Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  UploadPhotoView(whereComeTo: ""),
                            ),
                          );
                    // calInterestsSendApi();
                  },
                  child: Text(
                    AppLocalizations.of(context)?.skip ?? "Skip",
                    style: kRegularTextStyle.copyWith(
                        color: kBlue31,
                        decorationColor: kBlue31,
                        decoration: TextDecoration.underline),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> calInterestsSendApi() async {
    Map<String, dynamic> jsonData = {
      "interests": interests,
    };
    log(jsonData.toString());
    EasyLoading.show();
    await apiProvider.callIntersetsSendApi(jsonData).then((response) {
      EasyLoading.dismiss();
      if (response.success == true) {
        intersetsSendModel = response;
        widget.whereComeTo == "Personal Info View"
            ? Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const BottomBarScreen()),
                (route) => false)
            : Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UploadPhotoView(whereComeTo: ""),
                ),
              );
      } else if (response.success == false) {}
    });

    return;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<Progress>().setProgresss = 6 / 7;
    }).then((value) async {
      await interestApi();
    });
  }

  Future<void> interestApi() async {
    Map<String, dynamic> jsonData = {};
    showLoader(context);
    await apiProvider.callInterestApi(jsonData).then((response) {
      Navigator.pop(context);
      if (response.success == true) {
        interestModel = response;
        setState(() {});
      } else {
        log('Something Went Wrong...');
      }
    });
  }
}
