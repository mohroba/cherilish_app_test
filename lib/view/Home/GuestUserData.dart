import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Provider/homeProvider.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../main.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/bottom_sheet.dart';
import '../../widget/logoutPopUp.dart';
import '../Auth/signup_view.dart';
import '../Chat/sender_chat.dart';
import 'Tinder Widget/swipe_card.dart';

class GuestUserData extends StatefulWidget {
  const GuestUserData({super.key});

  @override
  State<GuestUserData> createState() => _GuestUserDataState();
}

class _GuestUserDataState extends State<GuestUserData> {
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
          child: SwipeCards(
            key: UniqueKey(),
            matchEngine: homeValue.matchEngine,
            itemBuilder: (BuildContext context, int index) {
              if (index >= 0 && index < homeValue.guestUserData.length) {
                return Container(
                  color: kPureWhite,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Stack(clipBehavior: Clip.none, children: [
                    Positioned.fill(
                      child: CachedNetworkImage(
                        imageUrl: index >= 0 &&
                                index < homeValue.guestUserData.length &&
                                homeValue.guestUserData[index].media != null &&
                                index <
                                    homeValue.guestUserData[index].media!.length
                            ? homeValue.guestUserData[index].media![index]
                            : "",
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
                        errorWidget: (context, url, error) => Center(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Image.asset(
                              kNoImage,
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                        top: 5,
                        right: 10,
                        child: IconButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (context) {
                                return Popover(
                                  id: homeValue.guestUserListModel?.data
                                          ?.data?[index].id ??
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
                      top: 20,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15.0, vertical: 10.0),
                        decoration: BoxDecoration(
                          color: kBlack12.withOpacity(0.45),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            homeValue.guestUserData[index].profileType?.title !=
                                    null
                                ? Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12.0, vertical: 3.0),
                                    margin: const EdgeInsets.all(2.0),
                                    decoration: BoxDecoration(
                                      color: kRedDE,
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                    child: Text(
                                      homeValue
                                              .guestUserListModel
                                              ?.data
                                              ?.data?[index]
                                              .profileType
                                              ?.title ??
                                          "",
                                      style: kRegularTextStyle.copyWith(
                                          color: kPureWhite),
                                    ),
                                  )
                                : const SizedBox(),
                            kHeightGap(5.0),
                            Text(
                              homeValue.guestUserListModel?.data?.data !=
                                          null &&
                                      index >= 0 &&
                                      index <
                                          homeValue.guestUserListModel!.data!
                                              .data!.length
                                  ? "${homeValue.guestUserListModel?.data?.data?[index].firstName ?? "N/A"} (${homeValue.guestUserListModel!.data!.data![index].gender?.name?[0] ?? "N/A"}), ${homeValue.guestUserListModel?.data?.data?[index].age != null ? homeValue.guestUserListModel!.data!.data![index].age.toString() : "N/A"}"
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
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    kActive,
                                    scale: 4.0,
                                  ),
                                  kWidthGap(5.0),
                                  Text(
                                    AppLocalizations.of(context)?.active_now ??
                                        "Active Now ",
                                    style: kRegularTextStyle.copyWith(
                                        color: kWhite),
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
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) {
                              return Popover(
                                id: homeValue.guestUserListModel?.data
                                        ?.data?[index].id ??
                                    "",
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
                            padding: const EdgeInsets.only(left: 20, right: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: Text(
                                    homeValue.guestUserListModel?.data?.data !=
                                                null &&
                                            index >= 0 &&
                                            index <
                                                homeValue.guestUserListModel!
                                                    .data!.data!.length
                                        ? "${homeValue.guestUserListModel?.data?.data?[index].firstName ?? "N/A"} ${homeValue.guestUserListModel!.data!.data![index].lastName ?? "N/A"} ${homeValue.guestUserListModel?.data?.data?[index].age != null ? homeValue.guestUserListModel!.data!.data![index].age.toString() : "N/A"}"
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
                                      homeValue.guestUserListModel?.data
                                                  ?.data?[index].distance !=
                                              0
                                          ? '${homeValue.guestUserListModel?.data?.data?[index].distance.toString() ?? "0.0"} ${AppLocalizations.of(context)?.km ?? "km"} ${AppLocalizations.of(context)?.away ?? "away"}'
                                          : '0.0 km',
                                      style: kRegularTextStyle.copyWith(
                                          color: kBlack, fontSize: 16.0),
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
                      bottom: MediaQuery.of(context).size.width * .3,
                      right: 0,
                      left: 0,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    sp!.getBool(LocalConfig.isLogin) == true
                                        ? homeValue.matchEngine.currentItem
                                            ?.nope()
                                        : showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return LogoutDialog(
                                                titleWidget: Image.asset(
                                                    kLogout,
                                                    width: 100,
                                                    height: 100),
                                                message: AppLocalizations.of(
                                                            context)
                                                        ?.please_create_an_account_to_access_this_feature ??
                                                    "Please Create account for access this feature !",
                                                messageStyle:
                                                    kRegularTextStyle.copyWith(
                                                        color: kBlack12,
                                                        fontSize: 16),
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
                                  child: Container(
                                    padding: const EdgeInsets.all(10.0),
                                    decoration: const BoxDecoration(
                                        color: kPureWhite,
                                        shape: BoxShape.circle),
                                    child: const Icon(Icons.close,
                                        size: 30, color: kOrange),
                                  ),
                                ),
                                kWidthGap(20.0),
                                GestureDetector(
                                  onTap: () {
                                    sp!.getBool(LocalConfig.isLogin) == true
                                        ? homeValue.matchEngine.currentItem
                                            ?.like()
                                        : showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return LogoutDialog(
                                                titleWidget: Image.asset(
                                                    kLogout,
                                                    width: 100,
                                                    height: 100),
                                                message: AppLocalizations.of(
                                                            context)
                                                        ?.please_create_an_account_to_access_this_feature ??
                                                    "Please Create account for access this feature !",
                                                messageStyle:
                                                    kRegularTextStyle.copyWith(
                                                        color: kBlack12,
                                                        fontSize: 16),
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
                                  child: Container(
                                    padding: const EdgeInsets.all(10.0),
                                    decoration: const BoxDecoration(
                                        color: kRedDE, shape: BoxShape.circle),
                                    child: const Icon(
                                      size: 40,
                                      Icons.favorite,
                                      color: kWhite,
                                    ),
                                  ),
                                ),
                                homeValue.guestUserListModel?.data?.data?[index]
                                            .isLiked ==
                                        true
                                    ? kWidthGap(20.0)
                                    : const SizedBox(),
                                homeValue.guestUserListModel?.data?.data?[index]
                                            .isLiked ==
                                        true
                                    ? GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => MyChatUI(
                                                  id: homeValue
                                                          .guestUserListModel
                                                          ?.data
                                                          ?.data?[index]
                                                          .id ??
                                                      "",
                                                  name:
                                                      "${homeValue.guestUserListModel?.data?.data?[index].firstName} ${homeValue.guestUserListModel?.data?.data?[index].lastName}",
                                                  profilePic: homeValue
                                                      .guestUserListModel
                                                      ?.data
                                                      ?.data?[index]
                                                      .profilePic,
                                                ),
                                              ));
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(10.0),
                                          decoration: const BoxDecoration(
                                              color: kPureWhite,
                                              shape: BoxShape.circle),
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
                    )
                  ]),
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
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
                  border: Border.all(color: Colors.green, width: 10.0)),
              child: Text(
                'Like',
                style: kBoldTextStyle.copyWith(fontSize: 50, color: kGreen),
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
                style: kBoldTextStyle.copyWith(fontSize: 50, color: kRedDE),
              ),
            ),
          ),
        )),
      );
    });
  }
}
