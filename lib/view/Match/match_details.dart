import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/utils/app_images.dart';
import 'package:cherlish/utils/size_gap.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/view/Match/Provider/likeProvider.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';

import '../../Netowork Service/apis.dart';
import '../../Netowork Service/local_service/local_config.dart';
import '../../Provider/homeProvider.dart';
import '../../main.dart';
import '../../utils/app_colors.dart';
import '../../widget/button.dart';
import '../Chat/sender_chat.dart';
import '../Home/Tinder Widget/swipe_card.dart';
import '../Subscription/subscription_view.dart';

class MatchDetailsScreen extends StatefulWidget {
  String? detailsID;
  String whereComeTo;
  MatchDetailsScreen({super.key, this.detailsID, required this.whereComeTo});

  @override
  State<MatchDetailsScreen> createState() => _MatchDetailsScreenState();
}

class _MatchDetailsScreenState extends State<MatchDetailsScreen> {
  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Listing Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  @override
  Widget build(BuildContext context) {
    print("called match details screen");
    return Consumer<LikeProvider>(builder: (context, value, child) {
      return SizedBox(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: kRedDE,
            automaticallyImplyLeading: false,
            centerTitle: false,
            title: Row(
              children: [
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back)),
                widthGap(10.0),
                Text(
                    "${value.likeUserDetailModel?.data?.firstName ?? ""} ${value.likeUserDetailModel?.data?.lastName ?? ""}"),
              ],
            ),
          ),
          body: RefreshIndicator(
            color: kRedE9,
            backgroundColor: kBackground,
            onRefresh: () async {
              print("refresh scren");
              context
                  .read<LikeProvider>()
                  .callLikeUserDetail(widget.detailsID ?? "", context);
              context.read<HomeProvider>().userOwnProfileApi();
            },
            child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CachedNetworkImage(
                      fit: BoxFit.fill,
                      imageUrl: value.likeUserDetailModel?.data?.profilePic !=
                              null
                          ? "${ApiConfig.imageUrl}${value.likeUserDetailModel?.data?.profilePic ?? ""}"
                          : (value.likeUserDetailModel?.data?.media ?? [])
                                  .isNotEmpty
                              ? "${value.likeUserDetailModel?.data?.media?[0]}"
                              : "",
                      imageBuilder: (context, image) => CircleAvatar(
                        backgroundImage: NetworkImage(
                          value.likeUserDetailModel?.data?.profilePic != null
                              ? "${ApiConfig.imageUrl}${value.likeUserDetailModel?.data?.profilePic ?? ""}"
                              : (value.likeUserDetailModel?.data?.media ?? [])
                                      .isNotEmpty
                                  ? "${value.likeUserDetailModel?.data?.media?[0]}"
                                  : "",
                        ),
                        radius: 50,
                      ),
                      placeholder: (context, url) =>
                          const CircularProgressIndicator(
                        color: kRedDE,
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 100,
                        width: 100,
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: kGrayA7),
                            image: const DecorationImage(
                                image: AssetImage(kNoProfile))),
                      ),
                    ),
                    kHeightGap(10),
                    Text(
                      "${value.likeUserDetailModel?.data?.firstName} (${value.likeUserDetailModel?.data?.gender?.name?[0] ?? ""})${value.likeUserDetailModel?.data?.age != null ? ', ${value.likeUserDetailModel?.data?.age}' : ''}" ??
                          "",
                      style: kBoldTextStyle.copyWith(fontSize: 16),
                    ),
                    heightGap(20.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppLocalizations.of(context)?.location ?? "Location",
                          style: kBoldTextStyle.copyWith(
                              fontSize: 16.0, color: kRedDE),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              color: kRedE9,
                              size: 20,
                            ),
                            Text(
                              "${value.likeUserDetailModel?.data?.distance?.toString() ?? "0.0"} ${AppLocalizations.of(context)?.km ?? "km"}",
                              style: kBoldTextStyle.copyWith(
                                  color: kRedE9, fontSize: 16.0),
                            ),
                          ],
                        ),
                      ],
                    ),
                    heightGap(20.0),
                    value.likeUserDetailModel?.data?.bio != null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.of(context)?.about ?? "About",
                                style: kBoldTextStyle.copyWith(
                                  fontSize: 16,
                                  color: kRedDE,
                                ),
                              ),
                              ReadMoreText(
                                value.likeUserDetailModel?.data?.bio ?? "",
                                trimLines: 3,
                                style: kRegularTextStyle.copyWith(
                                  fontSize: 14,
                                  color: kBlack12,
                                ),
                                colorClickableText: kBlue31,
                                trimMode: TrimMode.Line,
                                trimCollapsedText:
                                    AppLocalizations.of(context)?.read_more ??
                                        'Read more',
                                trimExpandedText:
                                    AppLocalizations.of(context)?.show_less ??
                                        ' Show less',
                                moreStyle: kRegularTextStyle.copyWith(
                                  fontSize: 13,
                                  color: kBlue31,
                                ),
                              )
                            ],
                          )
                        : const SizedBox(),
                    value.likeUserDetailModel?.data?.bio != null
                        ? heightGap(8.0)
                        : const SizedBox(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${AppLocalizations.of(context)?.marital_status ?? "Marital Status"} : ${value.likeUserDetailModel?.data?.maritalStatus?.name ?? "N/A"}",
                                style: kMediumTextStyle.copyWith(
                                  fontSize: 14.0,
                                  color: kBlack12,
                                ),
                              ),
                              kHeightGap(6.0),
                              Text(
                                "${AppLocalizations.of(context)?.looking_for_ ?? "Looking for"} : ${value.likeUserDetailModel?.data?.lookingFor?.name ?? "N/A"}",
                                style: kMediumTextStyle.copyWith(
                                  fontSize: 14.0,
                                  color: kBlack12,
                                ),
                              ),
                              kHeightGap(6.0),
                              Text(
                                "${AppLocalizations.of(context)?.religious_belief ?? "Religious Belief"} : ${value.likeUserDetailModel?.data?.religion?.name ?? "N/A"}",
                                style: kMediumTextStyle.copyWith(
                                  fontSize: 14.0,
                                  color: kBlack12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${AppLocalizations.of(context)?.gender ?? "Gender"} : ${value.likeUserDetailModel?.data?.gender?.name ?? "N/A"}",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                            kHeightGap(6.0),
                            Text(
                              "${AppLocalizations.of(context)?.height ?? "Height"} : ${double.parse(value.likeUserDetailModel?.data?.height?.toString() ?? "0").toStringAsFixed(1) ?? 0.0} Cm",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                            kHeightGap(12.0),
                          ],
                        ),
                      ],
                    ),
                    kHeightGap(20.0),
                    value.interests.isNotEmpty
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)?.interests ??
                                        "Interests",
                                    style: kBoldTextStyle.copyWith(
                                      fontSize: 16.0,
                                      color: kRedDE,
                                    ),
                                  ),
                                ],
                              ),
                              GridView.builder(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisSpacing: 0.0,
                                        // mainAxisExtent: .0,
                                        crossAxisSpacing: 15.0,
                                        childAspectRatio: 2.5),
                                itemCount: value.interests.length ?? 0,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  var data = value.interests[index];
                                  return Container(
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 10.0),
                                    decoration: BoxDecoration(
                                      color: kPureWhite,
                                      borderRadius: BorderRadius.circular(8.0),
                                      border: Border.all(
                                        color: kGrayD9,
                                        width: 2.0,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Center(
                                          child: Image.network(errorBuilder:
                                                  (context, error, stackTrace) {
                                            return const SizedBox();
                                          }, "${ApiConfig.imageUrl}${data.icon ?? ""}",
                                              scale: 3.5, color: kRedDE),
                                        ),
                                        kWidthGap(8.0),
                                        Center(
                                          child: Text(
                                            data.name ?? "",
                                            style: kRegularTextStyle.copyWith(
                                                color: kBlack12, fontSize: 16),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                              kHeightGap(20.0),
                            ],
                          )
                        : const SizedBox(),
                    value.likeUserDetailModel?.data?.qualification != null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.of(context)
                                        ?.education_qualification ??
                                    "Education Qualification",
                                style: kBoldTextStyle.copyWith(
                                  fontSize: 16.0,
                                  color: kRedDE,
                                ),
                              ),
                              kHeightGap(8.0),
                              Row(
                                children: [
                                  Image.asset(
                                    kGraduation,
                                    scale: 20,
                                    color: kRedDE,
                                  ),
                                  widthGap(10.0),
                                  Text(
                                    value.likeUserDetailModel?.data
                                            ?.qualification?.name ??
                                        "",
                                    style: kMediumTextStyle.copyWith(
                                      fontSize: 14.0,
                                      color: kBlack12,
                                    ),
                                  )
                                ],
                              ),
                              kWidthGap(9.0),
                              kHeightGap(20.0),
                            ],
                          )
                        : const SizedBox(),
                    value.likeUserDetailModel?.data?.profession != null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.of(context)?.profession ??
                                    "Profession",
                                style: kBoldTextStyle.copyWith(
                                  fontSize: 16.0,
                                  color: kRedDE,
                                ),
                              ),
                              kHeightGap(8.0),
                              Row(
                                children: [
                                  Image.asset(
                                    kEmployee,
                                    scale: 20,
                                    color: kRedDE,
                                  ),
                                  widthGap(10.0),
                                  Text(
                                    value.likeUserDetailModel?.data?.profession
                                            ?.name ??
                                        "",
                                    style: kMediumTextStyle.copyWith(
                                      fontSize: 14.0,
                                      color: kBlack12,
                                    ),
                                  )
                                ],
                              ),
                              kWidthGap(9.0),
                              kHeightGap(20.0),
                            ],
                          )
                        : const SizedBox(),
                    value.likeUserDetailModel?.data?.media != null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)?.gallery ??
                                        "Gallery",
                                    style: kBoldTextStyle.copyWith(
                                      fontSize: 16.0,
                                      color: kRedDE,
                                    ),
                                  ),
                                  // Text(
                                  //   "See all",
                                  //   style: kMediumTextStyle.copyWith(
                                  //     decoration: TextDecoration.underline,
                                  //     decorationColor: kBlue31,
                                  //     fontSize: 14.0,
                                  //     color: kBlue31,
                                  //   ),
                                  // ),
                                ],
                              ),
                              kHeightGap(10.0),
                              GridView.builder(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 5.0,
                                  crossAxisSpacing: 2.0,
                                ),
                                itemCount: value.likeUserDetailModel?.data
                                        ?.media?.length ??
                                    0,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  var mediaData = value
                                      .likeUserDetailModel?.data?.media?[index];
                                  // Assuming mediaData contains URLs of images
                                  return mediaData != null
                                      ? CachedNetworkImage(
                                          imageUrl: mediaData,
                                          fit: BoxFit.cover,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.5,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.4,
                                          imageBuilder:
                                              (context, imageProvider) =>
                                                  Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                              image: DecorationImage(
                                                image: imageProvider,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          progressIndicatorBuilder: (context,
                                                  url, downloadProgress) =>
                                              Center(
                                            child: CircularProgressIndicator(
                                              value: downloadProgress.progress,
                                              color: kRedDE,
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              Center(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                              ),
                                              child: Image.asset(
                                                kNoImage,
                                                fit: BoxFit.fitHeight,
                                              ),
                                            ),
                                          ),
                                        )
                                      : const SizedBox.shrink();
                                },
                              ),
                            ],
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: (value.likeUserDetailModel?.data?.isLiked ==
                      false &&
                  (sp?.getBool(LocalConfig.isPremium) == true))
              ? Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          context.read<MatchEngine>().createLikeApi(
                              false, widget.detailsID ?? "", context);
                          Navigator.pop(context);
                          setState(() {});
                        },
                        child: Container(
                            padding: const EdgeInsets.all(10),
                            margin: const EdgeInsets.symmetric(
                                horizontal: 10.0, vertical: 5.0),
                            decoration: const BoxDecoration(
                                color: kPureWhite,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                      color: kGrayD9,
                                      blurRadius: 5,
                                      spreadRadius: 2.0)
                                ]),
                            child: const Icon(
                              Icons.close,
                              color: kOrange,
                            )),
                      ),
                      kWidthGap(20),
                      InkWell(
                        onTap: () {
                          context
                              .read<MatchEngine>()
                              .createLikeApi(
                                  true, widget.detailsID ?? "", context)
                              .then((value) {
                            context.read<LikeProvider>().callLikeUserDetail(
                                widget.detailsID ?? "", context);
                          });

                          widget.whereComeTo = "";
                          setState(() {});
                        },
                        child: Container(
                            padding: const EdgeInsets.all(10),
                            margin: const EdgeInsets.symmetric(
                                horizontal: 10.0, vertical: 5.0),
                            decoration: const BoxDecoration(
                              color: kRedDE,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.favorite,
                              color: kPureWhite,
                            )),
                      ),
                    ],
                  ),
                )
              : (sp?.getBool(LocalConfig.isPremium) == true)
                  ? Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Button(
                          onTap: () {
                            print("tap 1");
                            print(
                                "user id is on match details ${value.likeUserDetailModel?.data?.id ?? ""}");
                            print(
                                "url is ${ApiConfig.imageUrl + value.likeUserDetailModel?.data?.profilePic ?? ""}");
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MyChatUI(
                                  id: value.likeUserDetailModel?.data?.id ?? "",
                                  name:
                                      "${value.likeUserDetailModel?.data?.firstName ?? ""} ${value.likeUserDetailModel?.data?.lastName ?? ""}",
                                  profilePic: ApiConfig.imageUrl +
                                          value.likeUserDetailModel?.data
                                              ?.profilePic ??
                                      "",
                                ),
                              ),
                            );
                          },
                          buttonText: (value
                                      .likeUserDetailModel?.data?.isMatched ??
                                  false)
                              ? AppLocalizations.of(context)?.say_hello
                              : (value.likeUserDetailModel?.data?.isLiked ??
                                      false)
                                  ? AppLocalizations.of(context)?.say_helloonly
                                  : ""),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Button(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SubscriptionView(
                                        comeTo: "Profile",
                                      )));
                        },
                        buttonText:
                            AppLocalizations.of(context)?.upgrade_plan ??
                                "Upgrade Plan!",
                      ),
                    ),
        ),
      );
    });
  }

  @override
  void initState() {
    log('message on screen');
    super.initState();
  }
}
