import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart' as cs;
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/Provider/userLikeListProvider.dart';
import 'package:cherlish/main.dart';
import 'package:cherlish/view/Home/Tinder%20Widget/swipe_card.dart';
import 'package:cherlish/view/Match/FollowersDetails.dart';
import 'package:cherlish/view/Match/ItsMatchView.dart';
import 'package:cherlish/view/Match/Provider/likeProvider.dart';
import 'package:cherlish/view/Subscription/subscription_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/logoutPopUp.dart';
import 'package:cherlish/widget/noDataFound.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/apis.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/text_style.dart';
import '../../widget/helper.dart';
import '../../widget/text_widget.dart';
import 'match_details.dart';

class LikedYouScreen extends StatefulWidget {
  const LikedYouScreen({super.key});

  @override
  State<LikedYouScreen> createState() => _LikedYouScreenState();
}

class _LikedYouScreenState extends State<LikedYouScreen> {
  ScrollController scrollController = ScrollController();

  final cs.CarouselSliderController carouselController = cs.CarouselSliderController();

  int currentIndex = 0;
  bool isUserPremium = true;
  bool isShowing = false;

  @override
  Widget build(BuildContext context) {
    return Consumer2<UserLikeListProvider, LikeProvider>(
        builder: (context, value, value2, child) {
      return Scaffold(
          body: Padding(
        padding: const EdgeInsets.only(right: 10.0, left: 10.0, top: 20.0),
        child: value.isLoading
            ? Center(
                child: SizedBox(
                  child: Lottie.asset(kNoData),
                ),
              )
            : isUserPremium
                ? value.likedYouUsers.isNotEmpty
                    ? RefreshIndicator(
                        color: kRedE9,
                        backgroundColor: kBackground,
                        onRefresh: () async {
                          getData();
                        },
                        child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: value.likedYouUsers.length,
                            itemBuilder: (context, index) {
                              var dataUserLike = value.likedYouUsers[index];
                              if ((index) % 3 == 0 && index > 0) {
                                return Column(
                                  children: [
                                    value2.bannerData.isNotEmpty
                                        ? Column(
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  log("currentIndex$currentIndex");
                                                },
                                                child: cs.CarouselSlider(
                                                  items: value2.bannerData
                                                      .map(
                                                        (item) => Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(2.0),
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20),
                                                            child:
                                                                Image.network(
                                                              "${item.image}",
                                                              fit: BoxFit.cover,
                                                              width: double
                                                                  .infinity,
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                      .toList(),
                                                  carouselController:
                                                      carouselController,
                                                  options: cs.CarouselOptions(
                                                    scrollPhysics:
                                                        const BouncingScrollPhysics(),
                                                    autoPlay: true,
                                                    aspectRatio: 3,
                                                    viewportFraction: 1,
                                                    onPageChanged:
                                                        (index, reason) {
                                                      setState(() {
                                                        currentIndex = index;
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ),
                                              heightGap(10.0),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: value2.bannerData
                                                    .asMap()
                                                    .entries
                                                    .map((entry) {
                                                  return GestureDetector(
                                                    onTap: () =>
                                                        carouselController
                                                            .animateToPage(
                                                                entry.key),
                                                    child: Container(
                                                      width: 7,
                                                      height: 7.0,
                                                      margin: const EdgeInsets
                                                          .symmetric(
                                                        horizontal: 3.0,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                          color: kRedE9,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                        color: currentIndex ==
                                                                entry.key
                                                            ? kRedE9
                                                            : Colors.white,
                                                      ),
                                                    ),
                                                  );
                                                }).toList(),
                                              ),
                                            ],
                                          )
                                        : const SizedBox(),
                                    const Divider(),
                                    // Profile widget
                                    InkWell(
                                      onTap: () {
                                        context
                                            .read<LikeProvider>()
                                            .callLikeUserDetail(
                                                dataUserLike.createdBy?.id ??
                                                    "",
                                                context)
                                            .then((value) {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  FollowersDetailsScreen(
                                                      id: dataUserLike
                                                              .createdBy?.id ??
                                                          ""),
                                            ),
                                          );
                                        });
                                      },
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CachedNetworkImage(
                                                      fit: BoxFit.fill,
                                                      imageUrl: dataUserLike
                                                                  .createdBy
                                                                  ?.profilePic !=
                                                              null
                                                          ? "${ApiConfig.imageUrl}${dataUserLike.createdBy?.profilePic ?? " "}"
                                                          : dataUserLike
                                                                      .createdBy
                                                                      ?.mediafiles?[
                                                                  0] ??
                                                              " ",
                                                      imageBuilder:
                                                          (context, image) =>
                                                              CircleAvatar(
                                                        backgroundColor:
                                                            kTransparent,
                                                        backgroundImage:
                                                            NetworkImage(
                                                          dataUserLike.createdBy
                                                                      ?.profilePic !=
                                                                  null
                                                              ? "${ApiConfig.imageUrl}${dataUserLike.createdBy?.profilePic ?? " "}"
                                                              : dataUserLike
                                                                      .createdBy
                                                                      ?.mediafiles?[0] ??
                                                                  " ",
                                                        ),
                                                        radius: 22,
                                                      ),
                                                      placeholder: (context,
                                                              url) =>
                                                          const CircularProgressIndicator(
                                                        color: kRedDE,
                                                      ),
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          Container(
                                                        height: 43,
                                                        width: 43,
                                                        clipBehavior: Clip
                                                            .antiAliasWithSaveLayer,
                                                        alignment:
                                                            Alignment.center,
                                                        decoration:
                                                            BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          border: Border.all(
                                                              color: kGrayA7),
                                                          image:
                                                              const DecorationImage(
                                                            image: NetworkImage(
                                                                "https://usuploads.s3.amazonaws.com/itlearn360/uploads/2018/12/dummy-profile-pic-300x300.jpg"),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    widthGap(10.0),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          TextWidget(
                                                            text:
                                                                "${dataUserLike.createdBy?.firstName.toString() ?? "N/A"} ${dataUserLike.createdBy?.lastName.toString() ?? "N/A"} (${dataUserLike.createdBy?.gender?.name?[0] ?? "N/A"}),  ${!(dataUserLike.createdBy?.isHideAge ?? false) ? dataUserLike.createdBy?.age ?? "" : "N/A"}",
                                                          ),
                                                          heightGap(5.0),
                                                          TextWidget(
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            text: dataUserLike
                                                                    .createdBy
                                                                    ?.bio ??
                                                                "N/A",
                                                            color: kBlack,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  value.docs[index].isMatch !=
                                                          true
                                                      ? showDialog(
                                                          context: context,
                                                          builder: (BuildContext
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
                                                                      ?.do_you_want_to_like_this_profile ??
                                                                  "Do you want to like this profile?",
                                                              messageStyle:
                                                                  kRegularTextStyle
                                                                      .copyWith(
                                                                          color:
                                                                              kBlack12,
                                                                          fontSize:
                                                                              16),
                                                              onTap: () {
                                                                if (value
                                                                        .docs[
                                                                            index]
                                                                        .isMatch !=
                                                                    true) {
                                                                  context
                                                                      .read<
                                                                          MatchEngine>()
                                                                      .createLikeApi(
                                                                          true,
                                                                          dataUserLike.createdBy?.id ??
                                                                              "",
                                                                          context)
                                                                      .then(
                                                                          (value1) {
                                                                    setState(
                                                                        () {
                                                                      value
                                                                          .docs[
                                                                              index]
                                                                          .isMatch = true;
                                                                    });
                                                                  });
                                                                }
                                                                Navigator.pop(
                                                                    context);
                                                                Navigator.push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                        builder: (context) =>
                                                                            ItsMatchScreen(
                                                                              id: dataUserLike.createdBy?.id ?? "",
                                                                              profilePic: dataUserLike.createdBy?.profilePic ?? "",
                                                                              name: "${dataUserLike.createdBy?.firstName ?? ""} ${dataUserLike.createdBy?.lastName ?? ""}",
                                                                            )));
                                                              },
                                                            );
                                                          })
                                                      : null;
                                                },
                                                child: Icon(
                                                  Icons.thumb_up,
                                                  color: dataUserLike.isMatch ==
                                                          true
                                                      ? kRedE9
                                                      : kGrayA7,
                                                ),
                                              )
                                            ],
                                          ),
                                          const Divider(),
                                        ],
                                      ),
                                    )
                                  ],
                                );
                              } else {
                                // Display profile
                                return InkWell(
                                  onTap: () {
                                    context
                                        .read<LikeProvider>()
                                        .callLikeUserDetail(
                                            dataUserLike.createdBy?.id ?? "",
                                            context)
                                        .then((value) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              MatchDetailsScreen(
                                                  detailsID: dataUserLike
                                                          .createdBy?.id ??
                                                      "",
                                                  whereComeTo: ''),
                                        ),
                                      );
                                    });
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  clipBehavior: Clip
                                                      .antiAliasWithSaveLayer,
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                          color: kGrayA7)),
                                                  height: 44,
                                                  width: 44,
                                                  child: Image.network(
                                                    dataUserLike.createdBy
                                                                ?.profilePic !=
                                                            null
                                                        ? "${ApiConfig.imageUrl}${dataUserLike.createdBy?.profilePic ?? " "}"
                                                        : (dataUserLike
                                                                    .createdBy
                                                                    ?.mediafiles
                                                                    ?.isNotEmpty ==
                                                                true
                                                            ? "${ApiConfig.imageUrl}${dataUserLike.createdBy?.mediafiles?[0] ?? " "}"
                                                            : "https://usuploads.s3.amazonaws.com/itlearn360/uploads/2018/12/dummy-profile-pic-300x300.jpg"),
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                widthGap(10.0),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      TextWidget(
                                                        text:
                                                            "${dataUserLike.createdBy?.firstName.toString() ?? "N/A"} ${dataUserLike.createdBy?.lastName.toString() ?? "N/A"} (${dataUserLike.createdBy?.gender?.name?[0] ?? "N/A"}),  ${!(dataUserLike.createdBy?.isHideAge ?? false) ? dataUserLike.createdBy?.age ?? "" : "N/A"}",
                                                      ),
                                                      heightGap(5.0),
                                                      TextWidget(
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        text: dataUserLike
                                                                .createdBy
                                                                ?.bio ??
                                                            "N/A",
                                                        color: kBlack,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              dataUserLike.isMatch != true
                                                  ? showDialog(
                                                      context: context,
                                                      builder: (BuildContext
                                                          context) {
                                                        return LogoutDialog(
                                                          titleWidget:
                                                              Image.asset(
                                                                  kLogout,
                                                                  width: 100,
                                                                  height: 100),
                                                          message: AppLocalizations
                                                                      .of(context)
                                                                  ?.do_you_want_to_like_this_profile ??
                                                              "Do you want to like this profile?",
                                                          messageStyle:
                                                              kRegularTextStyle
                                                                  .copyWith(
                                                                      color:
                                                                          kBlack12,
                                                                      fontSize:
                                                                          16),
                                                          onTap: () {
                                                            if (value
                                                                    .docs[index]
                                                                    .isMatch !=
                                                                true) {
                                                              context
                                                                  .read<
                                                                      MatchEngine>()
                                                                  .createLikeApi(
                                                                      true,
                                                                      dataUserLike
                                                                              .createdBy
                                                                              ?.id ??
                                                                          "",
                                                                      context)
                                                                  .then(
                                                                      (value1) {
                                                                setState(() {
                                                                  value
                                                                      .docs[
                                                                          index]
                                                                      .isMatch = true;
                                                                });
                                                              });
                                                            }
                                                            Navigator.pop(
                                                                context);
                                                            Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                    builder:
                                                                        (context) =>
                                                                            ItsMatchScreen(
                                                                              id: dataUserLike.createdBy?.id ?? "",
                                                                              profilePic: dataUserLike.createdBy?.profilePic ?? "",
                                                                              name: "${dataUserLike.createdBy?.firstName ?? ""} ${dataUserLike.createdBy?.lastName ?? ""}",
                                                                            )));
                                                          },
                                                        );
                                                      })
                                                  : null;
                                            },
                                            child: Icon(
                                              Icons.thumb_up,
                                              color:
                                                  dataUserLike.isMatch == true
                                                      ? kRedE9
                                                      : kGrayA7,
                                            ),
                                          )
                                        ],
                                      ),
                                      const Divider(),
                                    ],
                                  ),
                                );
                              }
                            }),
                      )
                    : buildNoDataFoundLayout()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(kLogout, width: 100, height: 100),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        AppLocalizations.of(context)
                                ?.your_free_plan_is_expired ??
                            "Your free plan is expire please update plan",
                        style: kRegularTextStyle.copyWith(
                          color: kBlack12,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Button(
                          buttonText:
                              AppLocalizations.of(context)?.upgrade_plan ??
                                  "Upgrade Plan",
                          isOutline: true,
                          buttonColor: kRedDE,
                          textColor: kPureWhite,
                          outlineColor: kRedDE,
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => SubscriptionView(
                                          comeTo: "Profile",
                                        )));
                          },
                        ),
                      ),
                    ],
                  ),
      ));
    });
  }

  Widget buildProfileWidget(likeData) {
    String getUserInfo(likeData) {
      String name = likeData?.user?.firstName ?? "";
      String lastname = likeData?.user?.lastName ?? "";
      String gender = likeData?.user?.gender?.name?[0] ?? "";
      String age = likeData?.user?.age?.toString() ?? "";
      if (gender.isNotEmpty && age.isNotEmpty) {
        return "$name $lastname ($gender), $age";
      } else if (gender.isNotEmpty) {
        return "$name $lastname ($gender)";
      } else if (age.isNotEmpty) {
        return "$name $lastname, $age";
      } else {
        return name;
      }
    }

    return GestureDetector(
      onTap: () {
        context
            .read<LikeProvider>()
            .callLikeUserDetail(likeData?.user?.id ?? "", context)
            .then((value) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MatchDetailsScreen(
                detailsID: likeData?.user?.id ?? "",
                whereComeTo: 'Following',
              ),
            ),
          );
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      clipBehavior: Clip.antiAliasWithSaveLayer,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: kGrayA7)),
                      height: 44,
                      width: 44,
                      child: Image.network(
                        likeData?.user?.profilePic != null
                            ? "${ApiConfig.imageUrl}${likeData?.user?.profilePic ?? " "}"
                            : (likeData?.user?.mediafiles?.isNotEmpty == true
                                ? "${ApiConfig.imageUrl}${likeData?.user?.mediafiles?[0] ?? " "}"
                                : "https://usuploads.s3.amazonaws.com/itlearn360/uploads/2018/12/dummy-profile-pic-300x300.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    widthGap(10.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            text: getUserInfo(likeData),
                          ),
                          heightGap(5.0),
                          TextWidget(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            text: likeData?.user?.bio ?? "N/A",
                            color: kBlack,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return LogoutDialog(
                          titleWidget:
                              Image.asset(kLogout, width: 100, height: 100),
                          message: AppLocalizations.of(context)
                                  ?.do_you_want_to_be_unlike_this_user ??
                              "Do you want to unlike this profile?",
                          messageStyle: kRegularTextStyle.copyWith(
                              color: kBlack12, fontSize: 16),
                          onTap: () {
                            context
                                .read<LikeProvider>()
                                .unLikeUserAPi(
                                  likeData?.id.toString() ?? "",
                                  context,
                                )
                                .then((value) async {
                              context
                                  .read<LikeProvider>()
                                  .likeListingApi(context);
                              Navigator.pop(context);
                            });
                          },
                        );
                      });
                },
                child: const Icon(
                  Icons.thumb_down_outlined,
                  color: kRedE9,
                ),
              )
            ],
          ),
          const Divider(),
        ],
      ),
    );
  }

  Future<void> checkUser() async {
    await Future.delayed(Duration.zero);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      isUserPremium = sp?.getBool(LocalConfig.isPremium) ?? false;
      setState(() {});
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void getData() {
    context
        .read<UserLikeListProvider>()
        .userLikeListingApi(context, type: 'like');
    context.read<LikeProvider>().callBanner();
  }

  @override
  void initState() {
    checkUser();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        getData();
      },
    );
    //   getData();
    //   if (!isUserPremium) {
    //     WidgetsBinding.instance.addPostFrameCallback((_) {
    //       if (!isUserPremium && !isShowing) {
    //         isShowing = true;
    //         showDialog(
    //             barrierDismissible: false,
    //             context: navigator.currentContext!,
    //             builder: (BuildContext context) {
    //               return UpgradeDialog(
    //                 titleWidget: Image.asset(kLogout, width: 100, height: 100),
    //                 message:
    //                     "Your plan is exceeded! Please subscibe for more. ",
    //                 messageStyle: kRegularTextStyle.copyWith(
    //                     color: kBlack12, fontSize: 16),
    //                 onTap: () {
    //                   Navigator.push(
    //                       context,
    //                       MaterialPageRoute(
    //                           builder: (context) => SubscriptionView(
    //                                 comeTo: "Profile",
    //                               )));
    //                 },
    //               );
    //             }).then((value) {
    //           isShowing = false;
    //         });
    //       }
    //     });
    //   }
    // });
    print("is premium $isUserPremium");

    super.initState();
  }

  void scrollListener() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if ((context.read<LikeProvider>().page) <
            (context.read<LikeProvider>().likeListModel?.data?.totalPages ??
                1)) {
          context.read<LikeProvider>().page++;
          context.read<LikeProvider>().likeListingApi(context);
        }
      }
    });
  }
}
