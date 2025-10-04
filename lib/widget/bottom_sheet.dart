import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/view/Chat/sender_chat.dart';
import 'package:cherlish/view/Profile/Profile_Edit_Provider/profile_edit_provider.dart';
import 'package:cherlish/widget/PopOverProvider/PopOverProvider.dart';
import 'package:cherlish/widget/button.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';
import 'package:share_plus/share_plus.dart';

import '../Netowork Service/local_service/local_config.dart';
import '../function/location.dart';
import '../main.dart';
import '../utils/app_colors.dart';
import '../utils/app_images.dart';
import '../utils/size_gap.dart';
import '../utils/text_style.dart';
import 'helper.dart';

class Popover extends StatefulWidget {
  String? id;

  Popover({
    super.key,
    this.id,
    required this.child,
  });
  final Widget child;

  @override
  State<Popover> createState() => _PopoverState();
}

class _PopoverState extends State<Popover> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 0), () async {
      if (sp!.getBool(LocalConfig.isLogin) == true) {
        // await context.read<PopOverProvider>().userDetailsApi(widget.id ?? "");
      } else {
        await context.read<MapController>().getLocation().then((value) async {
          await context.read<PopOverProvider>().guestUserDetailsApi(
              widget.id ?? "",
              Provider.of<MapController>(navigator.currentContext!,
                      listen: false)
                  .lat
                  .toString(),
              Provider.of<MapController>(navigator.currentContext!,
                      listen: false)
                  .long
                  .toString());
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer2<PopOverProvider, ProfileEditProvider>(
        builder: (context, value, value2, child) {
      print(
          "value.userDetailListModel?.data?.isHideAge is ${value.userDetailListModel?.data?.isHideAge}");
      return SingleChildScrollView(
        child: sp!.getBool(LocalConfig.isLogin) == true
            ? Container(
                margin: const EdgeInsets.all(5.0),
                padding: const EdgeInsets.all(10.0),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: const BorderRadius.all(Radius.circular(16.0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "${value.userDetailListModel?.data?.firstName ?? "N/A"} ${value.userDetailListModel?.data?.lastName ?? "N/A"} ${value.userDetailListModel?.data?.age != null && !(value.userDetailListModel?.data?.isHideAge ?? false) ? value.userDetailListModel?.data?.age.toString() : ""}",
                              style: kBoldTextStyle.copyWith(
                                color: kBlack,
                                fontSize: 18.0,
                              ),
                            ),
                          ),
                          InkWell(
                              onTap: () async {
                                // final dynamicLinkParams = DynamicLinkParameters(
                                //   //link: Uri.parse('https://play.google.com/store/apps/details?id=com.whatsapp&hl=en_IN&gl=US'),
                                //   link: Uri.parse('https://cherlishapps.page.link/ref?id=${widget.id}'),
                                //   uriPrefix: "https://cherlishapps.page.link",
                                //   androidParameters: const AndroidParameters(packageName: "com.app.cherlish.android"),
                                //   iosParameters: const IOSParameters(bundleId: "com.app.cherlishApp.ios"),
                                //     socialMetaTagParameters: SocialMetaTagParameters(
                                //         title: 'Invest in real estate from your mobile device',
                                //         description: 'Invest in real estate and commodities from your mobile device',
                                //         imageUrl: Uri.parse('https://astravestapp.com/static/header-icon-1633cb142c4'
                                //             '8f50d99c1d4f0d8657fc6.png')
                                //     )
                                // );
                                // final dynamicLink =
                                //     await FirebaseDynamicLinks.instance.buildShortLink(dynamicLinkParams);
                                // Share.share(dynamicLink.shortUrl.toString());

                                final url = await createDynamicLink(
                                    context, false, '${widget.id}');
                                print('urlurl');
                                print(url);
                                Share.share(url);

                                //
                                // Share.share(
                                //     'https://cherlishapps.page.link/userProfile');
                              },
                              child: const Icon(Icons.share)),
                        ],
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
                          value.userDetailListModel?.data?.distance != 0
                              ? '${value.userDetailListModel?.data?.distance.toString() ?? ""} km away'
                              : '0.0 km',
                          style: kRegularTextStyle.copyWith(
                              color: kBlack, fontSize: 16.0),
                        ),
                      ],
                    ),
                    heightGap(20.0),
                    value.userDetailListModel?.data?.bio == null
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
                              heightGap(5.0),
                              ReadMoreText(
                                value.userDetailListModel?.data?.bio ?? "N/A",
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
                              "${AppLocalizations.of(context)?.marital_status ?? "Marital Status"} : ${value.userDetailListModel?.data?.maritalStatus?.name ?? "N/A"}",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                            kHeightGap(6.0),
                            Text(
                              "${AppLocalizations.of(context)?.looking_for_ ?? "Looking for"} : ${value.userDetailListModel?.data?.lookingFor?.name ?? "N/A"}",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                            kHeightGap(6.0),
                            Text(
                              "${AppLocalizations.of(context)?.religious_belief ?? "Religious Belief"} : ${value.userDetailListModel?.data?.religion?.name ?? "N/A"}",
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
                              "${AppLocalizations.of(context)?.gender ?? "Gender"} : ${value.userDetailListModel?.data?.gender?.name ?? "N/A"}",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                            kHeightGap(6.0),
                            Text(
                              "${AppLocalizations.of(context)?.height ?? "Height"} : ${double.tryParse(value.userDetailListModel?.data?.height?.toString() ?? "")?.toStringAsFixed(1) ?? "0.0"} Cm",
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
                                  /*Text(
                                  "See all",
                                  style: kMediumTextStyle.copyWith(
                                    decoration: TextDecoration.underline,
                                    decorationColor: kBlue31,
                                    fontSize: 14.0,
                                    color: kBlue31,
                                  ),
                                ),*/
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
                                            return const SizedBox(); // Replace with an error placeholder widget if needed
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
                    value.userDetailListModel?.data?.qualification != null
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
                                    scale: 15,
                                    color: kRedDE,
                                  ),
                                  widthGap(10.0),
                                  Text(
                                    value.userDetailListModel?.data
                                            ?.qualification?.name ??
                                        "",
                                    style: kMediumTextStyle.copyWith(
                                      fontSize: 14.0,
                                      color: kRedDE,
                                    ),
                                  )
                                ],
                              ),
                              kWidthGap(9.0),
                              kHeightGap(20.0),
                            ],
                          )
                        : const SizedBox(),
                    value.userDetailListModel?.data?.profession != null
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
                                    scale: 15,
                                    color: kRedDE,
                                  ),
                                  widthGap(10.0),
                                  Text(
                                    value.userDetailListModel?.data?.profession
                                            ?.name ??
                                        "",
                                    style: kMediumTextStyle.copyWith(
                                      fontSize: 14.0,
                                      color: kRedDE,
                                    ),
                                  )
                                ],
                              ),
                              kWidthGap(9.0),
                              kHeightGap(20.0),
                            ],
                          )
                        : const SizedBox(),
                    value.userDetailListModel?.data?.isHideAlbum != true
                        ? value.userDetailListModel?.data?.media != null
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
                                      // mainAxisExtent: 0.5,
                                      crossAxisSpacing: 2.0,
                                    ),
                                    itemCount: value.userDetailListModel?.data
                                            ?.media?.length ??
                                        0,
                                    shrinkWrap: true,
                                    padding: EdgeInsets.zero,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      var mediaData = value.userDetailListModel
                                          ?.data?.media?[index];
                                      return CachedNetworkImage(
                                        imageUrl: mediaData ?? "",
                                        fit: BoxFit.cover,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        height:
                                            MediaQuery.of(context).size.height *
                                                .4,
                                        fadeOutCurve: Curves.bounceInOut,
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
                            : const SizedBox()
                        : const SizedBox(),
                    const SizedBox(
                      height: 15,
                    ),
                    if ((value2.getOwnProfileModel?.data?.package?.subscription
                                    ?.slug ??
                                "") ==
                            "platinum-plan" ||
                        value2.getOwnProfileModel?.data?.gender?.id ==
                            "65644370112e13f8cc5cdbb1")
                      Button(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MyChatUI(
                                  id: value.userDetailListModel?.data?.id,
                                  name:
                                      "${value.userDetailListModel?.data?.firstName.toString() ?? "N/A"} ${value.userDetailListModel?.data?.lastName.toString() ?? "N/A"}",
                                  profilePic: value.userDetailListModel?.data
                                              ?.profilePic !=
                                          null
                                      ? "${ApiConfig.imageUrl}${value.userDetailListModel?.data?.profilePic}"
                                      : (value.userDetailListModel?.data
                                                      ?.media ??
                                                  [])
                                              .isNotEmpty
                                          ? (value.userDetailListModel?.data
                                                  ?.media?[0] ??
                                              "")
                                          : " ",
                                ),
                              ),
                            );
                          },
                          buttonText:
                              AppLocalizations.of(context)!.say_helloonly)
                  ],
                ))
            : Container(
                margin: const EdgeInsets.all(5.0),
                padding: const EdgeInsets.all(10.0),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: const BorderRadius.all(Radius.circular(16.0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Text(
                        "${value.guestUserDetailModel?.data?.firstName ?? "N/A"} ${value.guestUserDetailModel?.data?.lastName ?? "N/A"} ${value.guestUserDetailModel?.data?.age != null ? value.guestUserDetailModel?.data?.age.toString() : "N/A"}",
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
                          size: 18.0,
                        ),
                        widthGap(2.0),
                        Text(
                          value.guestUserDetailModel?.data?.distance != 0
                              ? '${value.guestUserDetailModel?.data?.distance.toString() ?? "0.0"} ${AppLocalizations.of(context)?.km ?? "km"} ${AppLocalizations.of(context)?.away ?? "away"}'
                              : '0.0 km',
                          style: kRegularTextStyle.copyWith(
                              color: kBlack, fontSize: 16.0),
                        ),
                      ],
                    ),
                    heightGap(20.0),
                    value.guestUserDetailModel?.data?.bio == null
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
                                value.guestUserDetailModel?.data?.bio ?? "N/A",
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
                              "${AppLocalizations.of(context)?.marital_status ?? "Marital Status"} : ${value.guestUserDetailModel?.data?.maritalStatus?.name ?? "N/A"}",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                            kHeightGap(6.0),
                            Text(
                              "${AppLocalizations.of(context)?.looking_for_ ?? "Looking for"} : ${value.guestUserDetailModel?.data?.lookingFor?.name ?? "N/A"}",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                            kHeightGap(6.0),
                            Text(
                              "${AppLocalizations.of(context)?.religious_belief ?? "Religious Belief"} : ${value.guestUserDetailModel?.data?.religion?.name ?? "N/A"}",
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
                              "${AppLocalizations.of(context)?.gender ?? "Gender"} : ${value.guestUserDetailModel?.data?.gender?.name ?? "N/A"}",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                            kHeightGap(6.0),
                            Text(
                              "${AppLocalizations.of(context)?.height ?? "Height"} : ${double.tryParse(value.guestUserDetailModel?.data?.height?.toString() ?? "")?.toStringAsFixed(1) ?? "0.0"} Cm",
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
                    value.interestsList.isNotEmpty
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
                                  /*Text(
                                  "See all",
                                  style: kMediumTextStyle.copyWith(
                                    decoration: TextDecoration.underline,
                                    decorationColor: kBlue31,
                                    fontSize: 14.0,
                                    color: kBlue31,
                                  ),
                                ),*/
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
                                itemCount: value.interestsList.length ?? 0,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  var data = value.interestsList[index];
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
                                            return const SizedBox(); // Replace with an error placeholder widget if needed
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
                    value.guestUserDetailModel?.data?.qualification != null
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
                                    scale: 15,
                                    color: kRedDE,
                                  ),
                                  widthGap(10.0),
                                  Text(
                                    value.guestUserDetailModel?.data
                                            ?.qualification?.name ??
                                        "",
                                    style: kMediumTextStyle.copyWith(
                                      fontSize: 14.0,
                                      color: kRedDE,
                                    ),
                                  )
                                ],
                              ),
                              kWidthGap(9.0),
                              kHeightGap(20.0),
                            ],
                          )
                        : const SizedBox(),
                    value.guestUserDetailModel?.data?.profession != null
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
                                    scale: 15,
                                    color: kRedDE,
                                  ),
                                  widthGap(10.0),
                                  Text(
                                    value.guestUserDetailModel?.data?.profession
                                            ?.name ??
                                        "",
                                    style: kMediumTextStyle.copyWith(
                                      fontSize: 14.0,
                                      color: kRedDE,
                                    ),
                                  )
                                ],
                              ),
                              kWidthGap(9.0),
                              kHeightGap(20.0),
                            ],
                          )
                        : const SizedBox(),
                    value.guestUserDetailModel?.data?.media != null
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
                                  // mainAxisExtent: 0.5,
                                  crossAxisSpacing: 2.0,
                                ),
                                itemCount: value.guestUserDetailModel?.data
                                        ?.media?.length ??
                                    0,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  var mediaData = value.guestUserDetailModel
                                      ?.data?.media?[index];
                                  return CachedNetworkImage(
                                    imageUrl: mediaData ?? "",
                                    fit: BoxFit.cover,
                                    width: MediaQuery.of(context).size.width,
                                    height:
                                        MediaQuery.of(context).size.height * .4,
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
                              kHeightGap(10.0),
                            ],
                          )
                        : const SizedBox()
                  ],
                )),
      );
    });
  }

  Future<String> createDynamicLink(
    BuildContext context,
    bool short,
    String itemId,
  ) async {
    final DynamicLinkParameters parameters = DynamicLinkParameters(
      //add urlPrefix as per point 3.2
      uriPrefix: 'https://cherlishdatingapp.page.link/',
      //add link as per point 4.7
      link: Uri.parse('https://cherlishapps.page.link/profile?id=$itemId'),
      androidParameters: const AndroidParameters(
        packageName: "com.app.cherlish.android",
        minimumVersion: 0,
      ),
      iosParameters: const IOSParameters(
        bundleId: "com.app.cherlishApp.ios",
        minimumVersion: '0',
      ),
    );

    Uri url;
    if (short) {
      final ShortDynamicLink shortLink =
          await FirebaseDynamicLinks.instance.buildShortLink(parameters);
      url = shortLink.shortUrl;
    } else {
      url = await FirebaseDynamicLinks.instance.buildLink(parameters);
    }

    return url.toString();
  }
}


//  if ((profileView.getOwnProfileModel?.data?.package
//                                       ?.subscription?.slug ??
//                                   "") !=
//                               "platinum-plan")