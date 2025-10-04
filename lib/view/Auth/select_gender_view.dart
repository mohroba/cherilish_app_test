import 'dart:developer';

import 'package:cherlish/Response%20Model/GenderModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/view/Auth/your_interests_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../Response Model/AuthModel/LookingForDataModel.dart';
import '../../main.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/loader.dart';
import '../../widget/progress_bar.dart';

class GenderView extends StatefulWidget {
  const GenderView({super.key});

  @override
  State<GenderView> createState() => _GenderViewState();
}

class _GenderViewState extends State<GenderView> {
  int currentIndex = 0;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤  Looking For  Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  GenderModel? genderModel;

  List<GenderData>? genderData = [];
  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤  Update Profile ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  LookingForDataModel? lookingForDataModel;

  Set<int> selectedIndex = {};

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        child: Scaffold(
      backgroundColor: kBackground,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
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
              RichText(
                text: TextSpan(
                    text: "5",
                    style:
                        kRegularTextStyle.copyWith(color: kRedDE, fontSize: 20),
                    children: [
                      TextSpan(
                          text: "/7",
                          style: kRegularTextStyle.copyWith(
                              color: kBlack12, fontSize: 20))
                    ]),
              ),
              kHeightGap(16.0),
              progressBar(0.65),
              kHeightGap(20.0),
              Text(AppLocalizations.of(context)?.looking_for ?? "Looking for?",
                  style:
                      kRegularTextStyle.copyWith(fontSize: 24, color: kRedDE)),
              kHeightGap(20.0),
              ListView.builder(
                itemCount: genderData?.length ?? 0,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      currentIndex = index;
                      if (selectedIndex.contains(currentIndex)) {
                        selectedIndex.remove(currentIndex);
                      } else {
                        selectedIndex.add(currentIndex);
                      }

                      setState(() {});
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15.0, vertical: 15.0),
                      margin: const EdgeInsets.symmetric(vertical: 10.0),
                      decoration: BoxDecoration(
                        color: kPureWhite,
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(
                          color:
                              selectedIndex.contains(index) ? kRedDE : kGrayD9,
                          width: 2.0,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            genderData?[index].name ?? "",
                            style: kRegularTextStyle.copyWith(
                                color: selectedIndex.contains(index)
                                    ? kRedDE
                                    : kBlack12,
                                fontSize: 16),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.check,
                            color: selectedIndex.contains(index)
                                ? kRedDE
                                : kGrayA7,
                          )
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Button(
                onTap: () async {
                  await lookingApi();
                },
                buttonText: AppLocalizations.of(context)?.next ?? "Next"),
            kHeightGap(16.0),
            Center(
              child: GestureDetector(
                onTap: () async {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            YourInterestsView(whereComeTo: ""),
                      ));
                },
                child: Text(
                  AppLocalizations.of(context)?.skip ?? "Skip",
                  style: kRegularTextStyle.copyWith(
                      color: kBlue31,
                      decorationColor: kBlue31,
                      decoration: TextDecoration.underline),
                ),
              ),
            )
          ],
        ),
      ),
    ));
  }

  Future<void> genderApi() async {
    Map<String, dynamic> jsonData = {};
    showLoader(context);
    await apiProvider.callGenderApi(jsonData).then((response) {
      Navigator.pop(context);
      if (response.success == true) {
        genderModel = response;
        genderData = response.data?.data ?? [];
        setState(() {});

        ///home/inventcolabs/Desktop/dating updated 15 feb/cherlish-dating-app/lib/view/Auth/select_gender_view.dart
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<Progress>().setProgresss = 5 / 7;
    }).then((value) async {
      await genderApi();
    });
  }

  Future<void> lookingApi() async {
    Set<String> selectedIds = {};
    if (selectedIndex.isEmpty) {
      Fluttertoast.showToast(msg: 'Please Select Interests');
    } else {
      for (int item in selectedIndex) {
        selectedIds.add(genderData?[item].id ?? "");
      }

      Map<String, dynamic> jsonData = {
        "lookingFor": selectedIds.toList()
        // genderData?[currentIndex].id.toString(),
      };

      EasyLoading.show();

      await apiProvider.callLookingForApi(jsonData).then((response) {
        EasyLoading.dismiss();
        if (response.success == true) {
          lookingForDataModel = response;
          sp?.putString(LocalConfig.userId, response.data?.id ?? "");
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => YourInterestsView(whereComeTo: ""),
              ));
        } else if (response.success == false) {}
      }).onError((error, stackTrace) {
        EasyLoading.dismiss();
      });
    }
    return;
  }
}
