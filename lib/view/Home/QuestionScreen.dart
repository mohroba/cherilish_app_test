import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Provider/loader_controller.dart';
import 'package:cherlish/Response%20Model/RandomQuestionModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/size_gap.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/view/Home/Tinder%20Widget/swipe_card.dart';
import 'package:cherlish/view/Home/widgets/question_bottom_sheet.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:cherlish/widget/radio_button.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../Response Model/QuestionListModel.dart';
import '../../main.dart';

class QuestionView extends StatefulWidget {
  final void Function() onTap;
  final void Function() onTap1;
  String text;

  QuestionView(
      {super.key,
      required this.onTap,
      required this.onTap1,
      required this.text});

  @override
  State<QuestionView> createState() => _QuestionViewState();
}

class _QuestionViewState extends State<QuestionView> {
  int selectedQuestionIndex = 0;

  PageController pageController = PageController();
  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Create Like Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤
  QuestionListModel? questionListData;

  RandomQuestionModel? questionModel;
  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Create Like Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  int selectedAnswer = 0;

  String selectedOption = '';

  @override
  Widget build(BuildContext context) {
    return const SizedBox();
  }
  // List<String> options = ['Faces', 'Queen'];

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Listing Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      questionListApi();
    });
    super.initState();
  }

  Future<void> questionListApi() async {
    Map<String, dynamic> jsonData = {};
    LoaderProvider.instance.showLoader();
    await apiProvider.callQuestionRandomApi(jsonData).then((response) {
      LoaderProvider.instance.hideLoader();
      if (response.success == true) {
        questionListData = QuestionListModel(
            message: response.message,
            data: QData(
                data: [QuestionData.fromJson(response.data?.toJson() ?? {})]),
            status: response.status,
            statusText: response.statusText,
            success: response.success);
        var questionData = questionListData?.data?.data?[0];
        showCustomSheet(
            context,
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 5),
              height: MediaQuery.of(context).size.height * 0.70,
              // width: 380,
              decoration: const BoxDecoration(
                  color: kPureWhite,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  )),
              child: ListView(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CachedNetworkImage(
                    imageUrl: questionData?.media ?? "",
                    fit: BoxFit.cover,
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * .4,
                    fadeOutCurve: Curves.bounceInOut,
                    progressIndicatorBuilder:
                        (context, url, downloadProgress) => Center(
                      child: CircularProgressIndicator(
                        value: downloadProgress.progress,
                        color: kRedDE,
                      ),
                    ),
                    errorWidget: (context, url, error) => Center(
                      child: Image.asset(
                        "assets/icons/splash.png",
                        color: Colors.red,
                      ),
                    ),
                  ),
                  kHeightGap(20),
                  Text(
                    questionData?.title ?? "",
                    style: kMediumTextStyle.copyWith(fontSize: 16),
                  ),
                  kHeightGap(20),
                  Column(
                    children: List.generate(
                      questionData?.options?.length ?? 0,
                      (index1) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: CustomRadio(
                          value: index1,
                          groupValue: selectedAnswer,
                          onChanged: (value) {
                            log("Selected answer : $selectedAnswer");
                            setState(() {
                              selectedAnswer = value;
                            });
                          },
                          labelText:
                              questionData?.options?[index1].option ?? "",
                          comeToCompleteProfile: true,
                        ),
                      ),
                    ),
                  ),
                  kHeightGap(20),
                  Consumer<MatchEngine>(builder: (context, match, child) {
                    return Button(
                        onTap: () {
                          // if (1 ==
                          //     (questionListData?.data?.data?.length ?? 0) - 1) {
                            match.setAnswer(
                                questionData?.id ?? "",
                                questionData?.options?[selectedAnswer].id ??
                                    "");
                            widget.onTap();
                            // selectedAnswer = 0;
                            // setState(() {});
                            log("message");
                          // } else {
                          //   log("message1");
                          // }
                        },
                        buttonText:
                            AppLocalizations.of(context)?.save ?? "Save");
                  }),
                  kHeightGap(20),
                  Center(
                    child: GestureDetector(
                      onTap: widget.onTap1,
                      child: Text(
                        textAlign: TextAlign.center,
                        widget.text,
                        style: kMediumTextStyle.copyWith(color: kBlue31),
                      ),
                    ),
                  ),
                  heightGap(15.0),
                ],
              ),
            ));
        if (mounted) {
          setState(() {});
        }
      } else {
        log('Something Went Wrong...');
      }
    });
  }
}
