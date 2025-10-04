import 'dart:developer';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Provider/homeProvider.dart';
import 'package:cherlish/view/Match/ItsMatchView.dart';
import 'package:cherlish/widget/bottom_nav_provider.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/bottom_sheet.dart';
import '../../widget/loader.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import '../Chat/sender_chat.dart';
import 'Tinder Widget/swipe_card.dart';

class UserData extends StatefulWidget {
  const UserData({super.key});

  @override
  State<UserData> createState() => _UserDataState();
}

class _UserDataState extends State<UserData> {
  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(builder: (context, homeValue, child) {
      return Scaffold(
        body: Center(
          child: Container(
            color: kTransparent,
            alignment: Alignment.center,
            height: MediaQuery.of(context).size.height - kToolbarHeight,
            width: MediaQuery.of(context).size.width * 0.9,
            child: homeValue.userDataLoading
                ? showLoader(context)
                : homeValue.docs.isNotEmpty
                    ? SwipeCards(
                        key: UniqueKey(),
                        //65a0fa18dc2370301cf551fd
                        matchEngine: homeValue.matchEngine,
                        itemBuilder: (BuildContext context, int index) {
                          print("Current view id :: ${homeValue.docs[index].id}");
                          if (index >= 0 && index < homeValue.docs.length) {
                            return Container(
                              color: kPureWhite,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Stack(clipBehavior: Clip.none, children: [
                                Positioned.fill(
                                  child: PageView.builder(
                                    controller: homeValue.pageController,
                                    scrollDirection: Axis.horizontal,
                                    itemCount:
                                        homeValue.docs[index].media?.length,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    onPageChanged: (value) {
                                    },
                                    itemBuilder: (context, i) {
                                      final media = homeValue.docs[index]
                                          .media?[homeValue.pageChangeIndex];
                                      return homeValue.changing
                                          ? showLoader(context)
                                          : Stack(
                                              children: [
                                                SizedBox(
                                                  height: double.infinity,
                                                  child: CachedNetworkImage(
                                                    imageUrl: media ?? '',
                                                    fit: BoxFit.cover,
                                                    width:
                                                        MediaQuery.of(context)
                                                            .size
                                                            .width,
                                                    height:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            .4,
                                                    fadeOutCurve:
                                                        Curves.bounceInOut,
                                                    imageBuilder: (context,
                                                            imageProvider) =>
                                                        Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                        image: DecorationImage(
                                                          image: imageProvider,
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
                                                        value: downloadProgress
                                                            .progress,
                                                        color: kRedDE,
                                                      ),
                                                    ),
                                                    errorWidget:
                                                        (context, url, error) =>
                                                            Center(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0)),
                                                        child: Image.asset(
                                                          kNoImage,
                                                          fit: BoxFit.fitHeight,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: InkWell(
                                                          onTap: () {
                                                            if (homeValue
                                                                    .pageChangeIndex >
                                                                0) {
                                                              print('left');
                                                              setState(() {
                                                                homeValue
                                                                    .pageChangeIndex--;
                                                              });
                                                            }
                                                          },
                                                          splashColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          child: Container(
                                                            width: deviceWidth(
                                                                    context) *
                                                                0.50,
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          onTap: () {
                                                            setState(() {
                                                              if (homeValue
                                                                      .pageChangeIndex <
                                                                  (homeValue
                                                                          .docs[
                                                                              index]
                                                                          .media!
                                                                          .length -
                                                                      1)) {
                                                                print('right');
                                                                setState(() {
                                                                  homeValue
                                                                      .pageChangeIndex++;
                                                                });
                                                              }
                                                            });
                                                          },
                                                          child: Container(
                                                            width: deviceWidth(
                                                                    context) *
                                                                0.50,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            );
                                    },
                                  ),
                                ),
                                Positioned(
                                  left: 0,
                                  top: 10,
                                  right: 0,
                                  child: Row(
                                    children: List.generate(
                                      homeValue.docs[index].media?.length ?? 0,
                                      (index) => Expanded(
                                        child: Container(
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 5),
                                            decoration: BoxDecoration(
                                                color: homeValue
                                                            .pageChangeIndex /*_matchEngine.currentImage*/ ==
                                                        index
                                                    ? kRedE9
                                                    : kGrayD9,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        deviceWidth(context))),
                                            height: 5),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                    top: 20,
                                    right: 10,
                                    child: IconButton(
                                      onPressed: () {
                                        showModalBottomSheet(
                                          context: context,
                                          backgroundColor: Colors.transparent,
                                          builder: (context) {
                                            return Popover(
                                              id: homeValue.usersListModel?.data
                                                      ?.docs?[index].id ??
                                                  "",
                                              child: const SizedBox(),
                                            );
                                          },
                                        );
                                      },
                                      icon: const Icon(Icons.info_outlined),
                                      color: kRedDE,
                                    )),
                                Positioned(
                                  top: 30,
                                  left: 10,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15.0, vertical: 10.0),
                                    decoration: BoxDecoration(
                                      color: kBlack12.withOpacity(0.45),
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        homeValue.docs[index].profileType
                                                    ?.title !=
                                                null
                                            ? Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 12.0,
                                                        vertical: 3.0),
                                                margin:
                                                    const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  color: kRedDE,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                                child: Text(
                                                  homeValue
                                                          .usersListModel
                                                          ?.data
                                                          ?.docs?[index]
                                                          .profileType
                                                          ?.title ??
                                                      "",
                                                  style: kRegularTextStyle
                                                      .copyWith(
                                                          color: kPureWhite),
                                                ),
                                              )
                                            : const SizedBox(),
                                        kHeightGap(5.0),
                                        Text(
                                          homeValue.usersListModel?.data
                                                          ?.docs !=
                                                      null &&
                                                  index >= 0 &&
                                                  index <
                                                      homeValue.usersListModel!
                                                          .data!.docs!.length
                                              ? "${homeValue.usersListModel?.data?.docs?[index].firstName ?? "N/A"} (${homeValue.usersListModel!.data!.docs![index].gender?.name?[0] ?? "N/A"}), ${homeValue.usersListModel?.data?.docs?[index].age != null ? homeValue.usersListModel!.data!.docs![index].age.toString() : "N/A"}"
                                              : "N/A",
                                          style: kBoldTextStyle.copyWith(
                                            color: kPureWhite,
                                            fontSize: 18.0,
                                          ),
                                        ),
                                        kHeightGap(10.0),
                                        Container(
                                          padding: const EdgeInsets.all(2.0),
                                          decoration: BoxDecoration(
                                            border: Border.all(color: kGreen),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                kActive,
                                                scale: 4.0,
                                              ),
                                              kWidthGap(5.0),
                                              Text(
                                                AppLocalizations.of(context)
                                                        ?.active_now ??
                                                    "Active Now ",
                                                style: kRegularTextStyle
                                                    .copyWith(color: kWhite),
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  left: 0,
                                  child: GestureDetector(
                                    onTap: () {
                                      showModalBottomSheet(
                                        context: context,
                                        useSafeArea: true,
                                        backgroundColor: Colors.transparent,
                                        builder: (context) {
                                          return Popover(
                                            id: homeValue.usersListModel?.data?.docs?[index].id,
                                            child: const SizedBox(),
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: 100,
                                      width: 380,
                                      alignment: Alignment.center,
                                      decoration: const ShapeDecoration(
                                        color: kPureWhite,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(10.0),
                                            topRight: Radius.circular(10.0),
                                          ),
                                        ),
                                        shadows: <BoxShadow>[
                                          BoxShadow(
                                              color: kGrayA7,
                                              blurRadius: 5.0,
                                              offset: Offset(0.5, 0.6)),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 20, right: 20),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 5),
                                              child: Text(
                                                homeValue.usersListModel?.data
                                                                ?.docs !=
                                                            null &&
                                                        index >= 0 &&
                                                        index <
                                                            homeValue
                                                                .usersListModel!
                                                                .data!
                                                                .docs!
                                                                .length
                                                    ? "${homeValue.usersListModel?.data?.docs?[index].firstName ?? "N/A"} ${homeValue.usersListModel?.data?.docs?[index].lastName ?? "N/A"} ${homeValue.usersListModel?.data?.docs?[index].age != null ? homeValue.usersListModel?.data?.docs![index].age.toString() : "N/A"}"
                                                    : "N/A",
                                                style: kBoldTextStyle.copyWith(
                                                  color: kBlack,
                                                  fontSize: 18.0,
                                                ),
                                              ),
                                            ),
                                            heightGap(5.0),
                                            Row(
                                              children: [
                                                const Icon(
                                                  Icons.location_on_outlined,
                                                  color: kRedDE,
                                                  size: 15.0,
                                                ),
                                                widthGap(2.0),
                                                Text(
                                                  homeValue.usersListModel?.data ?.docs?[index] .distance !=
                                                          0
                                                      ? '${homeValue.usersListModel?.data?.docs?[index].distance.toString()} ${AppLocalizations.of(context)?.km ?? "km"} ${AppLocalizations.of(context)?.away ?? "away"}'
                                                      : '0.0 km',
                                                  style: kRegularTextStyle
                                                      .copyWith(
                                                          color: kBlack,
                                                          fontSize: 16.0),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom:
                                      MediaQuery.of(context).size.width * .3,
                                  right: 0,
                                  left: 0,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Align(
                                        alignment: Alignment.bottomCenter,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                homeValue
                                                    .matchEngine.currentItem
                                                    ?.nope();
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(10.0),
                                                decoration: const BoxDecoration(
                                                    color: kPureWhite,
                                                    shape: BoxShape.circle),
                                                child: const Icon(Icons.close,
                                                    size: 30, color: kOrange),
                                              ),
                                            ),
                                            kWidthGap(20.0),
                                            GestureDetector(
                                              onTap: () async {
                                                if (homeValue
                                                        .usersListModel
                                                        ?.data
                                                        ?.docs?[index]
                                                        .remoteLike ??
                                                    false) {
                                                  context.read<BottomNavProvider>().showAnimation(show: true);
                                                  await Future.delayed( const Duration(seconds: 3),
                                                    () {
                                                    context.read<
                                                              BottomNavProvider>()
                                                          .showAnimation(
                                                              show: false);
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) => ItsMatchScreen(
                                                                  id: homeValue
                                                                          .usersListModel
                                                                          ?.data
                                                                          ?.docs?[
                                                                              index]
                                                                          .id ??
                                                                      "",
                                                                  profilePic:
                                                                      homeValue.usersListModel?.data?.docs?[index].profilePic ?? "",
                                                                  name: homeValue
                                                                          .usersListModel
                                                                          ?.data
                                                                          ?.docs?[
                                                                              index]
                                                                          .firstName ??
                                                                      "")));
                                                    },
                                                  );
                                                }
                                                 homeValue.matchEngine.currentItem?.like();
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(10.0),
                                                decoration: const BoxDecoration(
                                                    color: kRedDE,
                                                    shape: BoxShape.circle),
                                                child: const Icon(
                                                  size: 40,
                                                  Icons.favorite,
                                                  color: kWhite,
                                                ),
                                              ),
                                            ),
                                            homeValue
                                                        .usersListModel
                                                        ?.data
                                                        ?.docs?[index]
                                                        .isLiked ==
                                                    true
                                                ? kWidthGap(20.0)
                                                : const SizedBox(),
                                            homeValue
                                                        .usersListModel
                                                        ?.data
                                                        ?.docs?[index]
                                                        .isLiked ==
                                                    true
                                                ? GestureDetector(
                                                    onTap: () {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              MyChatUI(
                                                            id: homeValue
                                                                    .usersListModel
                                                                    ?.data
                                                                    ?.docs?[
                                                                        index]
                                                                    .id ??
                                                                "",
                                                            name:
                                                                "${homeValue.usersListModel?.data?.docs?[index].firstName} ${homeValue.usersListModel?.data?.docs?[index].lastName}",
                                                            profilePic: homeValue
                                                                .usersListModel
                                                                ?.data
                                                                ?.docs?[index]
                                                                .profilePic,
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              10.0),
                                                      decoration:
                                                          const BoxDecoration(
                                                              color: kPureWhite,
                                                              shape: BoxShape
                                                                  .circle),
                                                      child: Image.asset(
                                                        kChat,
                                                        color: kRedDE,
                                                        scale: 3,
                                                      ),
                                                    ),
                                                  )
                                                : const SizedBox()
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ]),
                            );
                          } else {
                            return Container();
                          }
                        },
                        onStackFinished: () {},
                        itemChanged: (SwipeItem item, int index) {
                          log('changed');
                          setState(() {
                            homeValue.changing = true;
                            homeValue.pageChangeIndex = 0;
                            homeValue.changing = false;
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
                    : Lottie.asset(kDataNotFound),
          ),
        ),
      );
    });
  }
}
