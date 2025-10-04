import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart' as cs;
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/main.dart';
import 'package:cherlish/widget/NodataFound.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/apis.dart';
import '../../Provider/userLikeListProvider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../widget/helper.dart';
import '../../widget/text_widget.dart';
import '../Chat/sender_chat.dart';
import 'FollowersDetails.dart';
import 'Provider/likeProvider.dart';

class MatchedScreen extends StatefulWidget {
  const MatchedScreen({super.key});

  @override
  State<MatchedScreen> createState() => _MatchedScreenState();
}

class _MatchedScreenState extends State<MatchedScreen> {
  final cs.CarouselSliderController carouselController = cs.CarouselSliderController();
  bool isUserPremium = true;

  int currentIndex = 0;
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
                : value.matchedUsers.isNotEmpty
                    ? RefreshIndicator(
                        color: kRedE9,
                        backgroundColor: kBackground,
                        onRefresh: () async {
                          context
                              .read<UserLikeListProvider>()
                              .userLikeListingApi(context, type: 'match')
                              .then((value) {
                            context.read<LikeProvider>().callBanner();
                          });
                        },
                        child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: value.matchedUsers.length,
                            itemBuilder: (context, index) {
                              var dataUserLike = value.matchedUsers[index];
                              print(
                                  "is hide age ${dataUserLike.createdBy?.isHideAge ?? false}");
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
                                                                "${dataUserLike.createdBy?.firstName.toString() ?? "N/A"} ${dataUserLike.createdBy?.lastName.toString() ?? "N/A"} (${dataUserLike.createdBy?.gender?.name?[0] ?? "N/A"}), ${!(dataUserLike.createdBy?.isHideAge ?? false) ? dataUserLike.createdBy?.age ?? "" : "N/A"}",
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
                                                  print(
                                                      "my user id on follower screen :: >>>>  ${LocalConfig.userId}");
                                                  print(
                                                      "data user id  :: >>>>  ${dataUserLike.user}");
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          MyChatUI(
                                                        id: dataUserLike.createdBy?.id,
                                                        name:
                                                            "${dataUserLike.createdBy?.firstName.toString() ?? "N/A"} ${dataUserLike.createdBy?.lastName.toString() ?? "N/A"}",
                                                        profilePic: dataUserLike
                                                                    .createdBy
                                                                    ?.profilePic !=
                                                                null
                                                            ? "${ApiConfig.imageUrl}${dataUserLike.createdBy?.profilePic ?? " "}"
                                                            : dataUserLike
                                                                    .createdBy
                                                                    ?.mediafiles?[0] ??
                                                                " ",
                                                      ),
                                                    ),
                                                  );
                                                },
                                                child: const Icon(
                                                  Icons.chat,
                                                  color: kRedE9,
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
                                              print(
                                                  "my user id on follower screen 1:: >>>>  ${dataUserLike.user}");
                                              print(
                                                  "my user id data user id  1 :: >>>>  ${dataUserLike.user}");
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      MyChatUI(
                                                    id: dataUserLike.createdBy?.id,
                                                    name:
                                                        "${dataUserLike.createdBy?.firstName.toString() ?? "N/A"} ${dataUserLike.createdBy?.lastName.toString() ?? "N/A"}",
                                                    profilePic: dataUserLike
                                                                .createdBy
                                                                ?.profilePic !=
                                                            null
                                                        ? "${ApiConfig.imageUrl}${dataUserLike.createdBy?.profilePic ?? " "}"
                                                        : (dataUserLike.createdBy
                                                                        ?.mediafiles ??
                                                                    [])
                                                                .isNotEmpty
                                                            ? dataUserLike
                                                                    .createdBy
                                                                    ?.mediafiles![0] ??
                                                                ""
                                                            : "",
                                                  ),
                                                ),
                                              );
                                            },
                                            child: const Icon(
                                              Icons.chat,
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
                            }),
                      )
                    : buildNoDataFoundLayout()
            // : Column(
            //     crossAxisAlignment: CrossAxisAlignment.center,
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       Image.asset(kLogout, width: 100, height: 100),
            //       const SizedBox(
            //         height: 10,
            //       ),
            //       Text(
            //         AppLocalizations.of(context)
            //                 ?.your_free_plan_is_expired ??
            //             "Your free plan is expire please update plan",
            //         style: kRegularTextStyle.copyWith(
            //           color: kBlack12,
            //           fontSize: 16,
            //         ),
            //         textAlign: TextAlign.center,
            //       ),
            //       const SizedBox(
            //         height: 20,
            //       ),
            //       Padding(
            //         padding: const EdgeInsets.symmetric(horizontal: 20),
            //         child: Button(
            //           buttonText:
            //               AppLocalizations.of(context)?.upgrade_plan ??
            //                   "Upgrade Plan",
            //           isOutline: true,
            //           buttonColor: kRedDE,
            //           textColor: kPureWhite,
            //           outlineColor: kRedDE,
            //           onTap: () {
            //             Navigator.push(
            //                 context,
            //                 MaterialPageRoute(
            //                     builder: (context) => SubscriptionView(
            //                           comeTo: "Profile",
            //                         )));
            //           },
            //         ),
            //       ),
            //     ],
            //   ),
            ),
      );
    });
  }

  Future<void> getData() async {
    Future.delayed(const Duration(milliseconds: 100), () async {
      await context
          .read<UserLikeListProvider>()
          .userLikeListingApi(context, type: 'match');
      context.read<LikeProvider>().callBanner();
    });
  }

  @override
  void initState() {
    getData();
    checkUser();
    super.initState();
  }

  Future<void> checkUser() async {
    await Future.delayed(Duration.zero);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      isUserPremium = sp?.getBool(LocalConfig.isPremium) ?? false;
      setState(() {});
    });
  }
}
