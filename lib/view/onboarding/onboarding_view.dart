import 'package:cherlish/function/location.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../main.dart';
import '../../utils/text_style.dart';
import '../../widget/bottom_nav.dart';
import '../../widget/button.dart';
import '../../widget/helper.dart';
import '../../widget/text_widget.dart';
import '../Auth/signup_view.dart';

List<OnBoardingModel> data = [
  OnBoardingModel(
      img: kOnBoarding1,
      dis: AppLocalizations.of(navigator.currentContext!)
              ?.let_psychology_guide_you ??
          "Let Psychology Guide You to Your\nPerfect Partner",
      heading: AppLocalizations.of(navigator.currentContext!)?.explore_minds ??
          "Explore Minds.\nFind Your Match"),
  OnBoardingModel(
      img: kOnBoarding2,
      dis: AppLocalizations.of(navigator.currentContext!)?.meet_in_real_time ??
          "Meet in Real Time, Everywhere",
      heading:
          AppLocalizations.of(navigator.currentContext!)?.make_every_moment ??
              "Make Every Moment\nMemorable with\nSpontaneous Dating"),
  OnBoardingModel(
      img: kOnBoarding,
      dis: AppLocalizations.of(navigator.currentContext!)?.let_cherlish_lead ??
          "Let Cherlish Lead You to Like-Minded\nConnections",
      heading: AppLocalizations.of(navigator.currentContext!)
              ?.friendship_by_design ??
          "Friendship by\nDesign"),
  OnBoardingModel(
      img: kOnBoarding4,
      dis: AppLocalizations.of(navigator.currentContext!)
              ?.let_captivating_images ??
          "Let Captivating Images Guide You\nto Love",
      heading: AppLocalizations.of(navigator.currentContext!)
              ?.cherlish_connecting_souls ??
          "Cherlish Connecting\nSouls, Creating Bonds"),
];

class OnBoardingModel {
  String? img;
  String? heading;
  String? dis;

  OnBoardingModel({this.img, this.heading, this.dis});

  OnBoardingModel.fromJson(Map<String, dynamic> json) {
    img = json["img"];
    heading = json["heading"];
    dis = json["dis"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["img"] = img;
    data["heading"] = heading;
    data["dis"] = dis;
    return data;
  }
}

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class Slider {
  String? imgPath;

  dynamic title;
  dynamic des;
  Slider({this.title, this.des, this.imgPath});
}

class _OnBoardingViewState extends State<OnBoardingView> {
  PageController controller = PageController(
    viewportFraction: 1,
    keepPage: true,
  );
  int currentPos = 0;

  DateTime? currentBackPressTime;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: SizedBox(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height / 1.4,
                  child: PageView.builder(
                    physics: const ClampingScrollPhysics(),
                    itemCount: data.length ?? 0,
                    controller: controller,
                    onPageChanged: (i) {
                      setState(() {
                        currentPos = i;
                      });
                    },
                    itemBuilder: (BuildContext context, index) {
                      return Column(
                        children: [
                          Container(
                            height: MediaQuery.of(context).size.height / 2.1,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                  data[index].img ?? "",
                                ),
                              ),
                            ),
                          ),
                          heightGap(20.0),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              child: ListView(
                                // mainAxisAlignment: MainAxisAlignment.start,
                                // crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      textAlign: TextAlign.center,
                                      data[index].heading ?? "",
                                      style: const TextStyle(
                                        color: kRedDE,
                                        fontSize: 23,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  TextWidget(
                                    textAlign: TextAlign.center,
                                    text: data[index].dis ?? "",
                                    color: kGray68,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Poppins',
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                heightGap(20.0),
              ],
            ),
          ),
          bottomSheet: Container(
            color: Colors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 1,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: _buildPageIndicator(),
                          ),
                        ),
                      ),
                      heightGap(20),
                      sp!.getBool(LocalConfig.isLogin) == true
                          ? const SizedBox()
                          : Button(
                              onTap: () {
                                Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          sp!.getBool(LocalConfig.isLogin) ==
                                                  true
                                              ? const BottomBarScreen()
                                              : const SignUpView(),
                                    ),
                                    (route) => false);
                              },
                              buttonText:
                                  AppLocalizations.of(navigator.currentContext!)
                                          ?.create_an_account ??
                                      "Create an account",
                            ),
                      heightGap(20),
                      sp!.getBool(LocalConfig.isLogin) == true
                          ? const SizedBox()
                          : Center(
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            sp!.getBool(LocalConfig.isLogin) ==
                                                    true
                                                ? const BottomBarScreen()
                                                : const BottomBarScreen(
                                                    skipUser: "Skip to Home"),
                                      ),
                                      (route) => false);
                                },
                                child: Text(
                                  AppLocalizations.of(navigator.currentContext!)
                                          ?.skip_to_home ??
                                      'Skip to Home',
                                  style: kRegularTextStyle.copyWith(
                                      color: kBlue31,
                                      fontSize: 14,
                                      decoration: TextDecoration.underline,
                                      decorationColor: kBlue31),
                                ),
                              ),
                            ),
                      heightGap(20.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(
      Duration.zero,
      () async {
        sp?.getBool(LocalConfig.isLogin) == true
            ? await context
                .read<MapController>()
                .getLocation()
                .then((value) async {
                if (context.mounted) {
                  await context
                          .read<MapController>()
                          .popGetLocation() /*locationUpdate({
                  "lat": value.latitude.toString(),
                  "long": value.longitude.toString(),
                  "country": await getCountry(
                     double.parse(value.latitude.toString()),  double.parse(value.longitude.toString())),

                })*/
                      ;
                }
              })
            : null;
      },
    );
    controller.addListener(() {
      if (controller.page == data.length - 1) {
        if (sp?.getBool(LocalConfig.isLogin) == true) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const BottomBarScreen(),
            ),
          );
        } else {}
      }
    });
  }

  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
      currentBackPressTime = now;
      Fluttertoast.showToast(
        msg: AppLocalizations.of(context)?.please_click_back_again_to_exit ??
            'Please click back again to exit',
      );
      return Future.value(false);
    }
    return Future.value(true);
  }

  List<Widget> _buildPageIndicator() {
    List<Widget> list = [];
    for (int i = 0; i < 4; i++) {
      list.add(i == currentPos ? _indicator(true) : _indicator(false));
    }
    return list;
  }

  Widget _indicator(bool isActive) {
    return SizedBox(
      //height: 10,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.symmetric(horizontal: 8.0),
          height: isActive ? 10 : 10.0,
          width: isActive ? 10 : 10.0,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? kRedDE : kGray68,
          ),
        ),
      ),
    );
  }
}
