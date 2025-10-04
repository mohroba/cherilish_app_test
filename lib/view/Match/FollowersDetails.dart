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
import '../../utils/app_colors.dart';
import '../../widget/button.dart';
import '../Chat/sender_chat.dart';

class FollowersDetailsScreen extends StatefulWidget {
  String? id;

  FollowersDetailsScreen({super.key, this.id});

  @override
  State<FollowersDetailsScreen> createState() => _FollowersDetailsScreenState();
}

class _FollowersDetailsScreenState extends State<FollowersDetailsScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 0), () {
      context.read<LikeProvider>().callLikeUserDetail(widget.id ?? "", context);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print("follower details screen");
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
                      "${value.likeUserDetailModel?.data?.firstName ?? " "} ${value.likeUserDetailModel?.data?.lastName ?? " "}"),
                ],
              ),
            ),
            body: RefreshIndicator(
              color: kRedE9,
              backgroundColor: kBackground,
              onRefresh: () async {
                context
                    .read<LikeProvider>()
                    .callLikeUserDetail(widget.id ?? "", context);
              },
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 24.0, horizontal: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CachedNetworkImage(
                            fit: BoxFit.fill,
                            imageUrl:
                                "${ApiConfig.imageUrl}${value.likeUserDetailModel?.data?.profilePic ?? ""}",
                            imageBuilder: (context, image) => CircleAvatar(
                              backgroundColor: kTransparent,
                              backgroundImage: NetworkImage(
                                "${ApiConfig.imageUrl}${value.likeUserDetailModel?.data?.profilePic ?? ""}",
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
                        ],
                      ),
                      kHeightGap(10),
                      Text(
                        "${value.likeUserDetailModel?.data?.firstName} (${value.likeUserDetailModel?.data?.gender?.name?[0] ?? ""})${!(value.likeUserDetailModel?.data?.isHideAge ?? false) ? ', ${value.likeUserDetailModel?.data?.age ?? ""}' : ''}" ??
                            "",
                        style: kBoldTextStyle.copyWith(fontSize: 16),
                      ),
                      heightGap(20.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppLocalizations.of(context)?.location ??
                                "Location",
                            style: kBoldTextStyle.copyWith(
                                fontSize: 16.0, color: kRedDE),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                color: kRedDE,
                              ),
                              Text(
                                "${value.likeUserDetailModel?.data?.distance?.toString() ?? "0.0"} ${AppLocalizations.of(context)?.km ?? "km"}",
                                style: kBoldTextStyle.copyWith(
                                    color: kRedDE, fontSize: 12.0),
                              ),
                            ],
                          ),
                        ],
                      ),
                      heightGap(10.0),
                      value.likeUserDetailModel?.data?.bio != null
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocalizations.of(context)?.about ??
                                      "About",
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
                      heightGap(8.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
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
                                "${AppLocalizations.of(context)?.height ?? "Height"} : ${double.parse(value.likeUserDetailModel?.data?.height?.toString() ?? "0").toStringAsFixed(1) ?? 0.0} ${AppLocalizations.of(context)?.cm ?? "Cm"}",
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
                                        borderRadius:
                                            BorderRadius.circular(8.0),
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
                                            child: Image.network(
                                                "${ApiConfig.imageUrl}${data.icon ?? ""}",
                                                scale: 3.5,
                                                color: kRedE9),
                                          ),
                                          kWidthGap(8.0),
                                          Center(
                                            child: Text(
                                              data.name ?? "",
                                              style: kRegularTextStyle.copyWith(
                                                  color: kBlack, fontSize: 16),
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
                                      value.likeUserDetailModel?.data
                                              ?.profession?.name ??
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
                      /*value.likeUserDetailModel?.data?.isHideAlbum!=true?*/ value
                                      .likeUserDetailModel?.data?.media !=
                                  null &&
                              !(value.likeUserDetailModel?.data?.isHideAlbum ??
                                  false)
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
                                  ],
                                ),
                                kHeightGap(10.0),
                                GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 5.0,
                                    // mainAxisExtent: 0.5,
                                    crossAxisSpacing: 2.0,
                                  ),
                                  itemCount: value.likeUserDetailModel?.data
                                          ?.media?.length ??
                                      0,
                                  shrinkWrap: true,
                                  padding: EdgeInsets.zero,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    var mediaData = value.likeUserDetailModel
                                        ?.data?.media?[index];
                                    return CachedNetworkImage(
                                      imageUrl: mediaData ?? "",
                                      fit: BoxFit.cover,
                                      width: MediaQuery.of(context).size.width,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              .4,
                                      fadeOutCurve: Curves.bounceInOut,
                                      imageBuilder: (context, imageProvider) =>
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
                                      progressIndicatorBuilder:
                                          (context, url, downloadProgress) =>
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
                                                BorderRadius.circular(12.0)),
                                        child: Image.asset(
                                          kNoImage,
                                          fit: BoxFit.fitHeight,
                                        ),
                                      )),
                                    );
                                  },
                                ),
                              ],
                            )
                          : const SizedBox() /*:SizedBox(),*/
                    ],
                  ),
                ),
              ),
            ),
            bottomNavigationBar:
                // sp?.getBool(LocalConfig.isPremium) == true
                //     ?
                Padding(
              padding: const EdgeInsets.all(10.0),
              child: Button(
                onTap: () {
                  print("tap 3");
                  print(" widget.id ${widget.id}");
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyChatUI(
                        id: widget.id,
                        name:
                            "${value.likeUserDetailModel?.data?.firstName ?? ""} ${value.likeUserDetailModel?.data?.lastName ?? ""}",
                        profilePic: ApiConfig.imageUrl +
                                value.likeUserDetailModel?.data?.profilePic ??
                            "",
                      ),
                    ),
                  );
                },
                buttonText:
                    AppLocalizations.of(context)?.say_hello ?? "Say Hello!",
              ),
            )
            // : const SizedBox(),
            ),
      );
    });
  }
}
