import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Provider/csmProvider.dart';
import 'package:cherlish/Provider/homeProvider.dart';
import 'package:cherlish/Provider/purchase_provider.dart';
import 'package:cherlish/view/Home/Tinder%20Widget/swipe_card.dart';
import 'package:cherlish/view/Home/controller/data_controller.dart';
import 'package:cherlish/view/Home/widgets/progress_indicator.dart';
import 'package:cherlish/view/Match/ItsMatchView.dart';
import 'package:cherlish/widget/PopOverProvider/PopOverProvider.dart';
import 'package:cherlish/widget/bottom_nav_provider.dart';
import 'package:cherlish/widget/bottom_sheet.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:cherlish/widget/loader.dart';
import 'package:cherlish/widget/noDataFound.dart';
import 'package:cherlish/widget/notification_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../Response Model/GuestUserModel.dart';
import '../../Response Model/UsersListModel.dart';
import '../../function/location.dart';
import '../../main.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/text_style.dart';
import '../../widget/logoutPopUp.dart';
import '../Auth/signup_view.dart';
import '../Filter/filterView.dart';

class Content {
  final String? text;
  final Color? color;

  Content({this.text, this.color});
}

class HomeView extends StatefulWidget {
  final String? title;

  final String? guestUser;
  const HomeView({super.key, this.title, this.guestUser});

  @override
  HomeViewState createState() => HomeViewState();
}

class HomeViewState extends State<HomeView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();

  final PageController _pageController = PageController(initialPage: 0);
  int pageChangeIndex = 0;
  bool changing = false;
  bool likeAnimation = false;
  bool userDataLoading = false;
  late DataController dataController;

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Listing Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  // UsersListModel? usersListModel;

  // List<Docs> docs = [];
  List<String> media = [];
  // Todo: Guest User List

  // GuestUserListModel? guestUserListModel;

  // List<Data1> guestUserData = [];

  List<String> guestUserMedia = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      key: _scaffoldKey,
      // appBar:

      body: Stack(
        children: [
          widget.guestUser == null
              ? homePageCard()
              : Consumer<DataController>(
                  builder: (context, dataController, child) {
                  List<Data1>? guesUserList =
                      dataController.guestUserListModel?.data?.data ?? [];

                  return dataController.isLoading
                      ? Center(
                          child: SizedBox(
                            child: Lottie.asset(kNoData),
                          ),
                        )
                      : Center(
                          child: Container(
                          color: kTransparent,
                          alignment: Alignment.center,
                          height: MediaQuery.of(context).size.height,
                          width: MediaQuery.of(context).size.width,
                          child: guesUserList.isNotEmpty
                              ? SwipeCards(
                                  key: UniqueKey(),
                                  matchEngine: dataController.matchEngine,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    if (index >= 0 &&
                                        index < guesUserList.length) {
                                      return Container(
                                        color: kPureWhite,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        child: Stack(
                                            clipBehavior: Clip.none,
                                            children: [
                                              Positioned.fill(
                                                child: Stack(
                                                  children: [
                                                    CachedNetworkImage(
                                                      imageUrl: index >= 0 &&
                                                              index <
                                                                  guesUserList
                                                                      .length &&
                                                              guesUserList[
                                                                          index]
                                                                      .media !=
                                                                  null &&
                                                              index <
                                                                  guesUserList[
                                                                          index]
                                                                      .media!
                                                                      .length
                                                          ? guesUserList[index]
                                                              .media![index]
                                                          : "",
                                                      fit: BoxFit.cover,
                                                      width:
                                                          MediaQuery.of(context)
                                                              .size
                                                              .width,
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.70,
                                                      fadeOutCurve:
                                                          Curves.bounceInOut,
                                                      imageBuilder: (context,
                                                              imageProvider) =>
                                                          Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.0),
                                                          image:
                                                              DecorationImage(
                                                            image:
                                                                imageProvider,
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                      progressIndicatorBuilder:
                                                          (context, url,
                                                                  downloadProgress) =>
                                                              Center(
                                                        child:
                                                            CircularProgressIndicator(
                                                          value:
                                                              downloadProgress
                                                                  .progress,
                                                          color: kRedDE,
                                                        ),
                                                      ),
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          Center(
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Image.asset(
                                                            kNoImage,
                                                            fit: BoxFit
                                                                .fitHeight,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      bottom: 0,
                                                      right: 0,
                                                      left: 0,
                                                      child: Container(
                                                        height: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.45,
                                                        alignment: Alignment
                                                            .bottomCenter,
                                                        decoration: BoxDecoration(
                                                            gradient: LinearGradient(
                                                                begin: Alignment
                                                                    .topCenter,
                                                                end: Alignment
                                                                    .bottomCenter,
                                                                colors: [
                                                              Colors.white
                                                                  .withOpacity(
                                                                      0.0),
                                                              Colors.white,
                                                              Colors.white
                                                            ])),
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            showModalBottomSheet(
                                                              context: context,
                                                              isScrollControlled:
                                                                  true,
                                                              backgroundColor:
                                                                  Colors
                                                                      .transparent,
                                                              builder:
                                                                  (context) {
                                                                return Popover(
                                                                  id: guesUserList[
                                                                              index]
                                                                          .id ??
                                                                      "",
                                                                  child:
                                                                      const SizedBox(),
                                                                );
                                                              },
                                                            );
                                                          },
                                                          child: Container(
                                                            alignment: Alignment
                                                                .center,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 20,
                                                                      right:
                                                                          20),
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .end,
                                                                children: [
                                                                  const SizedBox(
                                                                    height: 60,
                                                                  ),
                                                                  Padding(
                                                                    padding: const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            5),
                                                                    child: Text(
                                                                        guesUserList.isNotEmpty && index >= 0 && index < guesUserList.length
                                                                            ? "${guesUserList[index].firstName ?? "N/A"} ${guesUserList[index].lastName ?? "N/A"} , ${guesUserList[index].age != null ? guesUserList[index].age.toString() : "N/A"}"
                                                                            : "N/A",
                                                                        style: kBoldTextStyle
                                                                            .copyWith(
                                                                          color:
                                                                              kBlack,
                                                                          fontSize:
                                                                              32.0,
                                                                        )),
                                                                  ),

                                                                  Container(
                                                                    // height: 70,
                                                                    padding: const EdgeInsets
                                                                        .symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            10),
                                                                    margin: const EdgeInsets
                                                                        .only(
                                                                        top: 20,
                                                                        left:
                                                                            10,
                                                                        right:
                                                                            20),
                                                                    width: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .width,
                                                                    decoration: BoxDecoration(
                                                                        borderRadius: BorderRadius.circular(15),
                                                                        boxShadow: [
                                                                          BoxShadow(
                                                                            color:
                                                                                Colors.grey.withOpacity(0.5),
                                                                            spreadRadius:
                                                                                0.1,
                                                                            blurRadius:
                                                                                0.1,
                                                                          ),
                                                                        ],
                                                                        color: Colors.white),
                                                                    child:
                                                                        Column(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: [
                                                                        Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.spaceBetween,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: [
                                                                            Text(
                                                                              "Location",
                                                                              // value.usersListModel?.data?.docs?[index].distance !=
                                                                              //         0
                                                                              //     ? '${value.usersListModel?.data?.docs?[index].distance.toString()} ${AppLocalizations.of(context)?.km ?? "km"} ${AppLocalizations.of(context)?.away ?? "away"}'
                                                                              //     : '0.0 km',
                                                                              style: kRegularTextStyle.copyWith(color: Colors.red, fontFamily: "Sk-Modernist-Bold", fontSize: 16.0),
                                                                            ),
                                                                            Container(
                                                                              height: 34,
                                                                              padding: const EdgeInsets.symmetric(horizontal: 10),
                                                                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.red.withOpacity(0.09)),
                                                                              child: Row(
                                                                                children: [
                                                                                  Image.asset(
                                                                                    klocationIcon,
                                                                                    height: 20,
                                                                                    width: 20,
                                                                                  ),
                                                                                  const SizedBox(
                                                                                    width: 5,
                                                                                  ),
                                                                                  Text(
                                                                                    "${guesUserList[index].distance.toString() ?? "0.0"} ${AppLocalizations.of(context)?.km ?? "km"}",
                                                                                    style: kBoldTextStyle.copyWith(
                                                                                      color: kRedDE,
                                                                                      fontSize: 12.0,
                                                                                    ),
                                                                                  )
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        Text(
                                                                          "${guesUserList[index].address}",
                                                                          style:
                                                                              kBoldTextStyle.copyWith(
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                            color:
                                                                                kBlack,
                                                                            fontSize:
                                                                                12.0,
                                                                          ),
                                                                        )
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  const SizedBox(
                                                                    height: 40,
                                                                  ),

                                                                  // Row(
                                                                  //   children: [
                                                                  //     const Icon(
                                                                  //       Icons
                                                                  //           .location_on_outlined,
                                                                  //       color:
                                                                  //           kRedDE,
                                                                  //       size:
                                                                  //           15.0,
                                                                  //     ),
                                                                  //     widthGap(
                                                                  //         2.0),
                                                                  //     Text(
                                                                  //       guesUserList[index].distance !=
                                                                  //               0
                                                                  //           ? '${guesUserList[index].distance.toString() ?? "0.0"} ${AppLocalizations.of(context)?.km ?? "km"} ${AppLocalizations.of(context)?.away ?? "away"}'
                                                                  //           : '0.0 km',
                                                                  //       style: kRegularTextStyle.copyWith(
                                                                  //           color:
                                                                  //               kBlack,
                                                                  //           fontSize:
                                                                  //               16.0),
                                                                  //     ),
                                                                  //   ],
                                                                  // ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              /// user details
                                              ///
                                              ///

                                              /// like dislike in guest module

                                              Positioned(
                                                  top: 0,
                                                  bottom: 0,
                                                  left: 0,
                                                  child: InkWell(
                                                    onTap: () {
                                                      sp!.getBool(LocalConfig
                                                                  .isLogin) ==
                                                              true
                                                          ? dataController
                                                              .matchEngine
                                                              .currentItem
                                                              ?.nope()
                                                          : showDialog(
                                                              context: context,
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return LogoutDialog(
                                                                  titleWidget:
                                                                      Image.asset(
                                                                          kLogout,
                                                                          width:
                                                                              100,
                                                                          height:
                                                                              100),
                                                                  message: AppLocalizations.of(
                                                                              context)
                                                                          ?.please_create_an_account_to_access_this_feature ??
                                                                      "Please Create account for access this feature !",
                                                                  messageStyle:
                                                                      kRegularTextStyle.copyWith(
                                                                          color:
                                                                              kBlack12,
                                                                          fontSize:
                                                                              16),
                                                                  onTap: () {
                                                                    Navigator.push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                const SignUpView()));
                                                                  },
                                                                );
                                                              });
                                                    },
                                                    child: Center(
                                                      child: Image.asset(
                                                        kdisLike,
                                                        height: 150,
                                                      ),
                                                    ),
                                                  )),

                                              Positioned(
                                                  top: 0,
                                                  bottom: 0,
                                                  right: 0,
                                                  child: InkWell(
                                                    onTap: () async {
                                                      sp!.getBool(LocalConfig
                                                                  .isLogin) ==
                                                              true
                                                          ? dataController
                                                              .matchEngine
                                                              .currentItem
                                                              ?.like()
                                                          : showDialog(
                                                              context: context,
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return LogoutDialog(
                                                                  titleWidget:
                                                                      Image.asset(
                                                                          kLogout,
                                                                          width:
                                                                              100,
                                                                          height:
                                                                              100),
                                                                  message: AppLocalizations.of(
                                                                              context)
                                                                          ?.please_create_an_account_to_access_this_feature ??
                                                                      "Please Create account for access this feature !",
                                                                  messageStyle:
                                                                      kRegularTextStyle.copyWith(
                                                                          color:
                                                                              kBlack12,
                                                                          fontSize:
                                                                              16),
                                                                  onTap: () {
                                                                    Navigator.push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                const SignUpView()));
                                                                  },
                                                                );
                                                              });
                                                    },
                                                    child: Center(
                                                      child: Image.asset(
                                                        klike,
                                                        height: 150,
                                                      ),
                                                    ),
                                                  )),
                                            ]),
                                      );
                                    } else {
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Center(
                                            child: Lottie.asset(
                                              kNoData,
                                            ),
                                          ),
                                          Center(
                                            child: Text(
                                              "",
                                              style: kBoldTextStyle.copyWith(
                                                  fontSize: 18, color: kRedDE),
                                            ),
                                          ),
                                        ],
                                      ); //
                                    }
                                  },
                                  onStackFinished: () {},
                                  itemChanged: (SwipeItem item, int index) {},
                                  leftSwipeAllowed: false,
                                  rightSwipeAllowed: false,
                                  upSwipeAllowed: true,
                                  fillSpace: true,
                                  likeTag: Container(
                                    margin: const EdgeInsets.all(15.0),
                                    padding: const EdgeInsets.all(10.0),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Colors.green, width: 10.0)),
                                    child: Text(
                                      'Like',
                                      style: kBoldTextStyle.copyWith(
                                          fontSize: 50, color: kGreen),
                                    ),
                                  ),
                                  nopeTag: Container(
                                    margin: const EdgeInsets.all(15.0),
                                    padding: const EdgeInsets.all(10.0),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.red, width: 10.0),
                                    ),
                                    child: Text(
                                      'DisLike',
                                      style: kBoldTextStyle.copyWith(
                                          fontSize: 50, color: kRedDE),
                                    ),
                                  ),
                                )
                              : buildNoDataFoundLayout(),
                        ));
                }),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withOpacity(0.02),
                      Colors.black.withOpacity(0.08),
                      Colors.black.withOpacity(0.08),
                    ]),
              ),
              child: AppBar(
                elevation: 0,
                backgroundColor: Colors.transparent,
                automaticallyImplyLeading: false,
                title: Image.asset(kAppWhiteLogo, scale: 10),
                actions: [
                  NotificationIconWidget(
                    guestUser: widget.guestUser,
                    onBackCallBack: () {
                      print("callback working");
                      Future.delayed(const Duration(seconds: 0), () async {
                        if (widget.guestUser == null) {
                          dataController.calluserListingApi(context);
                          context
                              .read<CSMProvider>()
                              .callNotificationCountApi();
                        } else {
                          context
                              .read<MapController>()
                              .getLocation()
                              .then((value) {
                            dataController.callGuestUserApi(context);
                          });
                        }
                        context.read<HomeProvider>().updateNoData(false);
                      });
                    },
                  ),
                  IconButton(
                    onPressed: sp!.getBool(LocalConfig.isLogin) == true
                        ? () async {
                            // context
                            //     .read<FilterProvider>()
                            //     .callAllCategory()
                            //     .then((value) async {
                            final filterResponse =
                                await Navigator.push<UsersListModel>(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const FilterView()));
                            log("${filterResponse?.toJson()}");
                            log("${filterResponse?.data?.docs?.length}");
                            if (filterResponse != null) {
                              dataController
                                  .updateFilterResponseData(filterResponse);
                            }
                            // });
                          }
                        : () {
                            showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return LogoutDialog(
                                    titleWidget: Image.asset(kLogout,
                                        width: 100, height: 100),
                                    message: AppLocalizations.of(context)
                                            ?.please_create_an_account_to_access_this_feature ??
                                        "Please Create account for access this feature !",
                                    messageStyle: kRegularTextStyle.copyWith(
                                        color: kBlack12, fontSize: 16),
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const SignUpView()));
                                    },
                                  );
                                });
                          },
                    icon: const Icon(
                      Icons.filter_list_rounded,
                      color: kPureWhite,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Consumer<BottomNavProvider>(
            builder: (context, value, child) {
              if (value.likeAnimation) {
                return Center(
                  child: Lottie.asset(
                    kLikeAnimation,
                  ),
                );
              } else {
                return const SizedBox();
              }
            },
          ),
        ],
      ),
    );
  }

  Consumer<DataController> homePageCard() {
    return Consumer<DataController>(builder: (context, value, child) {
      print("loader vale is ${value.isLoading}");
      return Center(
        child: Container(
          color: kTransparent,
          alignment: Alignment.center,
          height: MediaQuery.of(context).size.height - kToolbarHeight,
          // width: MediaQuery.of(context).size.width * 0.9,
          child: value.isLoading
              ? Center(
                  child: SizedBox(
                    child: Lottie.asset(kNoData),
                  ),
                )
              : (value.usersListModel?.data?.docs ?? []).isNotEmpty
                  ? SwipeCards(
                      key: UniqueKey(),
                      matchEngine: value.matchEngine,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          color: kPureWhite,
                          // padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Stack(clipBehavior: Clip.none, children: [
                            Positioned.fill(
                              child:
                                  (value.usersListModel?.data?.docs?[index]
                                                  .media ??
                                              [])
                                          .isNotEmpty
                                      ? StatefulBuilder(
                                          builder: (context, setState) {
                                          return Stack(
                                            children: [
                                              ImageWidgets(
                                                  onPageChanged: (p0) {
                                                    print("p0 is $p0");
                                                    setState(
                                                      () {
                                                        pageChangeIndex = p0;
                                                      },
                                                    );
                                                  },
                                                  dataController: value,
                                                  index: index,
                                                  pageController:
                                                      _pageController,
                                                  pageChangeIndex:
                                                      pageChangeIndex,
                                                  changing: changing),
                                              Positioned(
                                                bottom: 0,
                                                left: 0,
                                                right: 0,
                                                child: Container(
                                                  height: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.45,

                                                  // alignment: Alignment
                                                  //     .bottomCenter,
                                                  decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                          begin: Alignment
                                                              .topCenter,
                                                          end: Alignment
                                                              .bottomCenter,
                                                          colors: [
                                                        Colors.white
                                                            .withOpacity(0.0),
                                                        Colors.white,
                                                        Colors.white
                                                      ])),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      const SizedBox(
                                                        height: 45,
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 50,
                                                                right: 10,
                                                                left: 10),
                                                        child: SizedBox(
                                                          width: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .width,
                                                          child: Row(
                                                            children: List.generate(
                                                                value
                                                                        .usersListModel
                                                                        ?.data
                                                                        ?.docs?[
                                                                            index]
                                                                        .media
                                                                        ?.length ??
                                                                    0,
                                                                (indexvalue) {
                                                              print(
                                                                  "pageChangeIndex is $pageChangeIndex");
                                                              return Expanded(
                                                                  child:
                                                                      Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                  right: 10,
                                                                ),
                                                                child:
                                                                    CustomProgressIndicator(
                                                                  isSelected:
                                                                      indexvalue ==
                                                                          pageChangeIndex,
                                                                ),
                                                              ));
                                                            }),
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 30,
                                                                left: 10),
                                                        child: GestureDetector(
                                                          onTap: () async {
                                                            await context
                                                                .read<
                                                                    PopOverProvider>()
                                                                .userDetailsApi(value
                                                                        .usersListModel
                                                                        ?.data
                                                                        ?.docs?[
                                                                            index]
                                                                        .id ??
                                                                    "")
                                                                .then((valye2) {
                                                              showModalBottomSheet(
                                                                context:
                                                                    context,
                                                                backgroundColor:
                                                                    Colors
                                                                        .transparent,
                                                                builder:
                                                                    (context) {
                                                                  return Popover(
                                                                    id: value
                                                                            .usersListModel
                                                                            ?.data
                                                                            ?.docs?[index]
                                                                            .id ??
                                                                        "",
                                                                    child:
                                                                        const SizedBox(),
                                                                  );
                                                                },
                                                              );
                                                            });
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 0,
                                                                    right: 0),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .only(
                                                                          left:
                                                                              0),
                                                                  child: Text(
                                                                    value.usersListModel?.data?.docs != null &&
                                                                            index >=
                                                                                0 &&
                                                                            index <
                                                                                (value.usersListModel?.data?.docs?.length ?? 0)
                                                                        // value
                                                                        //     .usersListModel!
                                                                        //     .data!
                                                                        //     .docs!
                                                                        //     .length
                                                                        ? "${value.usersListModel?.data?.docs?[index].firstName ?? "N/A"} ${value.usersListModel?.data?.docs?[index].lastName ?? "N/A"} ${!(value.usersListModel?.data?.docs?[index].isHideAge ?? false) ? value.usersListModel?.data?.docs![index].age ?? "N?A" : ""}"
                                                                        : "N/A",
                                                                    style: kBoldTextStyle
                                                                        .copyWith(
                                                                      color:
                                                                          kBlack,
                                                                      fontSize:
                                                                          32.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                                heightGap(5.0),

                                                                /// user location

                                                                Container(
                                                                  // height: 70,
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          10),
                                                                  margin: const EdgeInsets
                                                                      .only(
                                                                      top: 20,
                                                                      left: 10,
                                                                      right:
                                                                          20),
                                                                  width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .width,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                              15),
                                                                          boxShadow: [
                                                                            BoxShadow(
                                                                              color: Colors.grey.withOpacity(0.5),
                                                                              spreadRadius: 0.1,
                                                                              blurRadius: 0.1,
                                                                            ),
                                                                          ],
                                                                          color:
                                                                              Colors.white),
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Row(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceBetween,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            "Location",
                                                                            // value.usersListModel?.data?.docs?[index].distance !=
                                                                            //         0
                                                                            //     ? '${value.usersListModel?.data?.docs?[index].distance.toString()} ${AppLocalizations.of(context)?.km ?? "km"} ${AppLocalizations.of(context)?.away ?? "away"}'
                                                                            //     : '0.0 km',
                                                                            style: kRegularTextStyle.copyWith(
                                                                                color: Colors.red,
                                                                                fontFamily: "Sk-Modernist-Bold",
                                                                                fontSize: 16.0),
                                                                          ),
                                                                          Container(
                                                                            height:
                                                                                34,
                                                                            padding:
                                                                                const EdgeInsets.symmetric(horizontal: 10),
                                                                            decoration:
                                                                                BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.red.withOpacity(0.09)),
                                                                            child:
                                                                                Row(
                                                                              children: [
                                                                                Image.asset(
                                                                                  klocationIcon,
                                                                                  height: 20,
                                                                                  width: 20,
                                                                                ),
                                                                                const SizedBox(
                                                                                  width: 5,
                                                                                ),
                                                                                Text(
                                                                                  "${value.usersListModel?.data?.docs?[index].distance.toString()} ${AppLocalizations.of(context)?.km ?? "km"}",
                                                                                  style: kBoldTextStyle.copyWith(
                                                                                    color: kRedDE,
                                                                                    fontSize: 12.0,
                                                                                  ),
                                                                                )
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      if (value.usersListModel?.data?.docs?[index].address !=
                                                                              null &&
                                                                          (value.usersListModel?.data?.docs?[index].address ?? "")
                                                                              .isNotEmpty)
                                                                        Text(
                                                                          "${value.usersListModel?.data?.docs?[index].address}",
                                                                          style:
                                                                              kBoldTextStyle.copyWith(
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                            color:
                                                                                kBlack,
                                                                            fontSize:
                                                                                12.0,
                                                                          ),
                                                                        )
                                                                    ],
                                                                  ),
                                                                ),

                                                                // Row(
                                                                //   children: [
                                                                //     const Icon(
                                                                //       Icons
                                                                //           .location_on_outlined,
                                                                //       color: kRedDE,
                                                                //       size: 15.0,
                                                                //     ),
                                                                //     widthGap(2.0),
                                                                //     Text(
                                                                //       value.usersListModel?.data?.docs?[index]
                                                                //                   .distance !=
                                                                //               0
                                                                //           ? '${value.usersListModel?.data?.docs?[index].distance.toString()} ${AppLocalizations.of(context)?.km ?? "km"} ${AppLocalizations.of(context)?.away ?? "away"}'
                                                                //           : '0.0 km',
                                                                //       style: kRegularTextStyle.copyWith(
                                                                //           color:
                                                                //               kBlack,
                                                                //           fontSize:
                                                                //               16.0),
                                                                //     ),
                                                                //   ],
                                                                // ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        })
                                      : Center(
                                          child: Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        12.0)),
                                            child: Image.asset(
                                              kNoImage,
                                              fit: BoxFit.fitHeight,
                                            ),
                                          ),
                                        ),
                            ),

                            /// like dislike btb
                            Positioned(
                                top: 0,
                                bottom: 0,
                                left: 0,
                                child: InkWell(
                                  onTap: () {
                                    value.matchEngine.currentItem?.nope();
                                  },
                                  child: Center(
                                    child: Image.asset(
                                      kdisLike,
                                      height: 150,
                                    ),
                                  ),
                                )),

                            Positioned(
                                top: 0,
                                bottom: 0,
                                right: 0,
                                child: InkWell(
                                  onTap: () async {
                                    if (value.usersListModel?.data?.docs?[index]
                                            .remoteLike ??
                                        false) {
                                      context
                                          .read<BottomNavProvider>()
                                          .showAnimation(show: true);
                                      await Future.delayed(
                                        const Duration(seconds: 3),
                                        () {
                                          context
                                              .read<BottomNavProvider>()
                                              .showAnimation(show: false);
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ItsMatchScreen(
                                                          id: value
                                                                  .usersListModel
                                                                  ?.data
                                                                  ?.docs?[index]
                                                                  .id ??
                                                              "",
                                                          profilePic: value
                                                                  .usersListModel
                                                                  ?.data
                                                                  ?.docs?[index]
                                                                  .profilePic ??
                                                              "",
                                                          name: value
                                                                  .usersListModel
                                                                  ?.data
                                                                  ?.docs?[index]
                                                                  .firstName ??
                                                              "")));
                                        },
                                      );
                                    }
                                    value.matchEngine.currentItem?.like();
                                  },
                                  child: Center(
                                    child: Image.asset(
                                      klike,
                                      height: 150,
                                    ),
                                  ),
                                )),

                            //// indicator
                            // Positioned(
                            //   left: 0,
                            //   top: 10,
                            //   right: 0,
                            //   child: Row(
                            //     children: List.generate(
                            //       value.usersListModel?.data?.docs?[index].media
                            //               ?.length ??
                            //           0,
                            //       (index) => Expanded(
                            //         child: Container(
                            //             margin: const EdgeInsets.symmetric(
                            //                 horizontal: 5),
                            //             decoration: BoxDecoration(
                            //                 color:
                            //                     pageChangeIndex /*_matchEngine.currentImage*/ ==
                            //                             index
                            //                         ? kRedE9
                            //                         : kGrayD9,
                            //                 borderRadius: BorderRadius.circular(
                            //                     deviceWidth(context))),
                            //             height: 5),
                            //       ),
                            //     ),
                            //   ),
                            // ),

                            /// user details fileds

                            /// user name field

                            // Positioned(
                            //   top: 30,
                            //   left: 10,
                            //   child: Container(
                            //     padding: const EdgeInsets.symmetric(
                            //         horizontal: 15.0, vertical: 10.0),
                            //     decoration: BoxDecoration(
                            //       color: kBlack12.withOpacity(0.45),
                            //       borderRadius: BorderRadius.circular(12.0),
                            //     ),
                            //     child: Column(
                            //       crossAxisAlignment: CrossAxisAlignment.start,
                            //       children: [
                            //         value.usersListModel?.data?.docs?[index]
                            //                     .profileType?.title !=
                            //                 null
                            //             ? Container(
                            //                 padding: const EdgeInsets.symmetric(
                            //                     horizontal: 12.0,
                            //                     vertical: 3.0),
                            //                 margin: const EdgeInsets.all(2.0),
                            //                 decoration: BoxDecoration(
                            //                   color: kRedDE,
                            //                   borderRadius:
                            //                       BorderRadius.circular(12.0),
                            //                 ),
                            //                 child: Text(
                            //                   value
                            //                           .usersListModel
                            //                           ?.data
                            //                           ?.docs?[index]
                            //                           .profileType
                            //                           ?.title ??
                            //                       "",
                            //                   style: kRegularTextStyle.copyWith(
                            //                       color: kPureWhite),
                            //                 ),
                            //               )
                            //             : const SizedBox(),
                            //         kHeightGap(5.0),
                            //         Text(
                            //           value.usersListModel?.data?.docs !=
                            //                       null &&
                            //                   index >= 0 &&
                            //                   index <
                            //                       (value.usersListModel?.data
                            //                               ?.docs?.length ??
                            //                           0)

                            //               // value
                            //               //     .usersListModel!
                            //               //     .data!
                            //               //     .docs!
                            //               //     .length
                            //               ? "${value.usersListModel?.data?.docs?[index].firstName ?? "N/A"} (${value.usersListModel!.data!.docs![index].gender?.name?[0] ?? "N/A"}), ${!(value.usersListModel?.data?.docs?[index].isHideAge ?? false) ? value.usersListModel!.data!.docs![index].age ?? "N?A" : "N/A"}"
                            //               : "N/A",
                            //           style: kBoldTextStyle.copyWith(
                            //             color: kPureWhite,
                            //             fontSize: 18.0,
                            //           ),
                            //         ),
                            //         kHeightGap(10.0),
                            //         Container(
                            //           padding: const EdgeInsets.all(2.0),
                            //           decoration: BoxDecoration(
                            //             border: Border.all(color: kGreen),
                            //             borderRadius:
                            //                 BorderRadius.circular(12.0),
                            //           ),
                            //           child: Row(
                            //             children: [
                            //               Image.asset(
                            //                 kActive,
                            //                 scale: 4.0,
                            //               ),
                            //               kWidthGap(5.0),
                            //               Text(
                            //                 AppLocalizations.of(context)
                            //                         ?.active_now ??
                            //                     "Active Now ",
                            //                 style: kRegularTextStyle.copyWith(
                            //                     color: kWhite),
                            //               )
                            //             ],
                            //           ),
                            //         )
                            //       ],
                            //     ),
                            //   ),
                            // ),
                          ]),
                        );

                        // if (index >= 0 && index < docs.length) {
                        //   return

                        // } else {
                        //   Future.delayed(const Duration(seconds: 0),
                        //       () {
                        //     value.updateNoData(true);
                        //   });
                        //   print("swaped done");
                        //   return buildNoDataFoundLayout(); //
                        // }
                      },
                      onStackFinished: () {
                        print("no more profiles");
                      },
                      itemChanged: (SwipeItem item, int index) {
                        log('changed');
                        setState(() {
                          changing = true;
                          pageChangeIndex = 0;
                          changing = false;
                        });
                      },
                      leftSwipeAllowed: true,
                      rightSwipeAllowed: true,
                      upSwipeAllowed: true,
                      fillSpace: true,
                      likeTag: Container(
                        margin: const EdgeInsets.all(15.0),
                        padding: const EdgeInsets.all(10.0),
                        decoration: BoxDecoration(
                            border:
                                Border.all(color: Colors.green, width: 10.0)),
                        child: Text(
                          'Like',
                          style: kBoldTextStyle.copyWith(
                              fontSize: 50, color: kGreen),
                        ),
                      ),
                      nopeTag: Container(
                        margin: const EdgeInsets.all(15.0),
                        padding: const EdgeInsets.all(10.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.red, width: 10.0),
                        ),
                        child: Text(
                          'DisLike',
                          style: kBoldTextStyle.copyWith(
                              fontSize: 50, color: kRedDE),
                        ),
                      ),
                    )
                  : buildNoDataFoundLayout(),
        ),
      );
    });
  }

  // Future<void> guestUserApi() async {
  //   Map<String, dynamic> jsonData = {};

  //   // showLoader(navigator.currentContext!);
  //   await apiProvider
  //       .callGuestUserApi(
  //           jsonData,
  //           Provider.of<MapController>(context, listen: false).lat.toString(),
  //           Provider.of<MapController>(context, listen: false).long.toString())
  //       .then((response) {
  //     // Navigator.pop(navigator.currentContext!);
  //     if (response.success == true) {
  //       guestUserListModel = response;
  //       guestUserData = response.data?.data ?? [];
  //       setState(() {});
  //       log('doc length :: ${guestUserData.length}');
  //     } else {
  //       log('Something Went Wrong...');
  //     }
  //     context.read<HomeProvider>().updateNoData(false);
  //   });
  // }

  // guestUserOnnIt() async {
  //   await guestUserApi().then((value) {
  //     for (int i = 0; i < (guestUserListModel?.data?.data?.length ?? 0); i++) {
  //       log("guestUserListModel?.data?.docs?[i]${guestUserListModel?.data?.data?[i].id}");
  //       _swipeItems.add(
  //         SwipeItem(
  //           content: guestUserListModel?.data?.data?[i],
  //           onSlideUpdate: (SlideRegion? region) async {
  //             log("Region $region");
  //           },
  //         ),
  //       );
  //       log('Skip Items Count :: ${_swipeItems.length}');
  //     }
  //     _matchEngine = MatchEngine(
  //       swipeItems: _swipeItems,
  //       questions: ["1", "2", "3"],
  //     );
  //   });

  //   setState(() {});
  // }

  @override
  void initState() {
    super.initState();
    dataController = Provider.of<DataController>(context, listen: false);
    Future.delayed(const Duration(seconds: 2), () async {
      if (widget.guestUser == null) {
        dataController.calluserListingApi(context);
        context.read<CSMProvider>().callNotificationCountApi();
      } else {
        if(mounted) {
          context.read<MapController>().getLocation().then((value) {
          dataController.callGuestUserApi(context);
        });
        }
      }
      PurchaseProvider purchaseProvider = context.read<PurchaseProvider>();
      context.read<HomeProvider>().updateNoData(false);
    });
  }
}

class ImageWidgets extends StatelessWidget {
  const ImageWidgets({
    super.key,
    required this.pageController,
    required this.dataController,
    required this.pageChangeIndex,
    required this.changing,
    required this.index,
    required this.onPageChanged,
  });

  final PageController pageController;
  final int pageChangeIndex;
  final int index;
  final bool changing;

  final Function(int) onPageChanged;
  final DataController dataController;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: pageController,
      scrollDirection: Axis.horizontal,
      itemCount:
          dataController.usersListModel?.data?.docs?[index].media?.length,
      physics: const AlwaysScrollableScrollPhysics(),
      onPageChanged: (value) {
        onPageChanged(value);
      },
      itemBuilder: (context, i) {
        final media = dataController
            .usersListModel?.data?.docs?[index].media?[pageChangeIndex];
        return changing
            ? showLoader(context)
            : Stack(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.70,
                    child: CachedNetworkImage(
                        imageUrl: media ?? '',
                        fit: BoxFit.cover,
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height * .4,
                        fadeOutCurve: Curves.bounceInOut,
                        imageBuilder: (context, imageProvider) => Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.0),
                                image: DecorationImage(
                                  image: imageProvider,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                        progressIndicatorBuilder:
                            (context, url, downloadProgress) => Center(
                                  child: CircularProgressIndicator(
                                    value: downloadProgress.progress,
                                    color: kRedDE,
                                  ),
                                ),
                        errorWidget: (context, url, error) {
                          print("error in image loading $error");
                          return Center(
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.0)),
                              child: Image.asset(
                                kNoImage,
                                fit: BoxFit.fitHeight,
                              ),
                            ),
                          );
                        }),
                  ),
                ],
              );
      },
    );
  }
}
