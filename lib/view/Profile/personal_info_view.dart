import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/view/Profile/personal_info_edit_view.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../widget/button.dart';
import '../Auth/upload_photo_view.dart';
import '../Auth/your_interests_view.dart';
import 'Profile_Edit_Provider/profile_edit_provider.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  @override
  Widget build(BuildContext context) {
    print("hello world");
    return SizedBox(
      child:
          Consumer<ProfileEditProvider>(builder: (context, profileView, child) {
        return Scaffold(
          backgroundColor: kBackground,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: kRedDE,
            title: Row(
              children: [
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back)),
                widthGap(10.0),
                Text(
                  AppLocalizations.of(context)?.personal_info ??
                      "Personal Info",
                  // style: kRegularTextStyle.copyWith(fontSize: 15),
                ),
              ],
            ),
          ),
          body: RefreshIndicator(
            color: kRedE9,
            backgroundColor: kBackground,
            onRefresh: () async {
              await profileView.userOwnProfileApi();
            },
            child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CachedNetworkImage(
                            fit: BoxFit.fill,
                            imageUrl:
                                "${ApiConfig.imageUrl}${profileView.getOwnProfileModel?.data?.profilePic ?? ""}",
                            imageBuilder: (context, image) => CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    "${ApiConfig.imageUrl}${profileView.getOwnProfileModel?.data?.profilePic ?? ""}",
                                  ),
                                  radius: 46,
                                ),
                            placeholder: (context, url) =>
                                const CircularProgressIndicator(
                                  color: kRedDE,
                                ),
                            errorWidget: (context, url, error) => Container(
                                  height: 96,
                                  width: 96,
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: kGrayA7),
                                      image: const DecorationImage(
                                          image: AssetImage(kNoProfile))),
                                )),
                        kWidthGap(10.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            kHeightGap(10.0),
                            Center(
                              child: profileView.getOwnProfileModel == null
                                  ? const Text("")
                                  : Text(
                                      "${profileView.getOwnProfileModel?.data?.firstName} ${profileView.getOwnProfileModel?.data?.lastName} (${profileView.getOwnProfileModel?.data?.age ?? ""})",
                                      style:
                                          kBoldTextStyle.copyWith(fontSize: 16),
                                    ),
                            ),
                            kHeightGap(5.0),
                            Text(
                              profileView.getOwnProfileModel?.data?.email
                                      ?.toString() ??
                                  "" ??
                                  '',
                              style: kRegularTextStyle.copyWith(
                                  fontSize: 14, color: kGrayA7),
                            ),
                            kHeightGap(5.0),
                            Text(
                              "(+${profileView.getOwnProfileModel?.data?.dialCode}) ${profileView.getOwnProfileModel?.data?.mobileNumber}" ??
                                  '',
                              style: kRegularTextStyle.copyWith(
                                  fontSize: 14, color: kGrayA7),
                            ),
                          ],
                        ),
                      ],
                    ),
                    heightGap(20.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context)?.location ?? "Location",
                          style: kBoldTextStyle.copyWith(
                              color: kRedDE, fontSize: 16.0),
                        ),
                        kHeightGap(6.0),
                        Text(
                          profileView.getOwnProfileModel?.data?.address
                                  ?.toString() ??
                              "",
                          style: kRegularTextStyle.copyWith(
                              color: kBlack12, fontSize: 14.0),
                        ),
                        kHeightGap(20.0),
                      ],
                    ),
                    Column(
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
                          profileView.getOwnProfileModel?.data?.bio
                                  ?.toString() ??
                              'N/A',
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
                                  'Show less',
                          moreStyle: kRegularTextStyle.copyWith(
                            fontSize: 13,
                            color: kBlue31,
                          ),
                        ),
                      ],
                    ),
                    kHeightGap(6.0),
                    heightGap(8.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                "${AppLocalizations.of(context)?.marital_status ?? "Marital Status"}: ${profileView.getOwnProfileModel?.data?.maritalStatus?.name ?? "N/A"}",
                                style: kMediumTextStyle.copyWith(
                                    fontSize: 14.0, color: kBlack12)),
                            kHeightGap(6.0),
                            Text(
                                "${AppLocalizations.of(context)?.looking_for_ ?? "Looking for"}: ${profileView.getOwnProfileModel?.data?.lookingFor?.name ?? "N/A"}",
                                style: kMediumTextStyle.copyWith(
                                    fontSize: 14.0, color: kBlack12)),
                            kHeightGap(6.0),
                            Text(
                                "${AppLocalizations.of(context)?.religious_belief ?? "Religious Belief"}: ${profileView.getOwnProfileModel?.data?.religion?.name ?? "N/A"}",
                                style: kMediumTextStyle.copyWith(
                                    fontSize: 14.0, color: kBlack12)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                "${AppLocalizations.of(context)?.gender ?? "Gender"}: ${profileView.getOwnProfileModel?.data?.gender?.name ?? "N/A"}",
                                style: kMediumTextStyle.copyWith(
                                  fontSize: 14.0,
                                  color: kBlack12,
                                )),
                            kHeightGap(6.0),
                            Text(
                              "${AppLocalizations.of(context)?.height ?? "Height"}: ${(profileView.getOwnProfileModel?.data?.height) ?? "0"} ${profileView.getOwnProfileModel?.data?.heightUnit ?? ""}",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                            kHeightGap(6.0),
                            Text(
                              "${AppLocalizations.of(context)?.weight ?? "Weight"}: ${profileView.getOwnProfileModel?.data?.weight != null ? double.parse(profileView.getOwnProfileModel?.data?.weight.toString() ?? "0") : '0.0'} ${profileView.getOwnProfileModel?.data?.weightUnit ?? ""}",
                              style: kMediumTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    kHeightGap(20.0),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppLocalizations.of(context)?.interests ??
                                  "Interests",
                              style: kBoldTextStyle.copyWith(
                                fontSize: 16.0,
                                color: kRedDE,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                log("Add Interest");
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => YourInterestsView(
                                          whereComeTo: "Personal Info View"),
                                    ));
                              },
                              child: Text(
                                "Edit",
                                style: kMediumTextStyle.copyWith(
                                  decoration: TextDecoration.underline,
                                  decorationColor: kBlue31,
                                  fontSize: 14.0,
                                  color: kBlue31,
                                ),
                              ),
                            ),
                          ],
                        ),
                        profileView.interests.isNotEmpty
                            ? GridView.builder(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisSpacing: 0.0,
                                        crossAxisSpacing: 15.0,
                                        childAspectRatio: 2.5),
                                itemCount: profileView.interests.length ?? 0,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  var interestsData =
                                      profileView.interests[index];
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
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.network(
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return const SizedBox(); // Replace with an error placeholder widget if needed
                                          },
                                          "${ApiConfig.imageUrl}${interestsData.icon ?? ""}",
                                          scale: 3.5,
                                          color: kRedDE,
                                        ),
                                        kWidthGap(8.0),
                                        Flexible(
                                          child: Text(
                                            interestsData.name ?? "",
                                            style: kRegularTextStyle.copyWith(
                                                color: kBlack12,
                                                fontSize: 16,
                                                overflow:
                                                    TextOverflow.ellipsis),
                                            maxLines: 2,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              )
                            : const SizedBox(),
                        kHeightGap(20.0),
                      ],
                    ),
                    profileView.getOwnProfileModel?.data?.qualification?.name !=
                            null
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
                                    profileView.getOwnProfileModel?.data
                                            ?.qualification?.name ??
                                        "N/A",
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
                    kHeightGap(20.0),
                    profileView.getOwnProfileModel?.data?.profession?.name !=
                            null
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
                                    profileView.getOwnProfileModel?.data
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
                              kHeightGap(10.0),
                            ],
                          )
                        : const SizedBox(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppLocalizations.of(context)?.gallery ??
                                  "Gallery",
                              style: kBoldTextStyle.copyWith(
                                fontSize: 16.0,
                                color: kRedDE,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => UploadPhotoView(
                                        images: profileView.media,
                                        whereComeTo: "Personal info"),
                                  ),
                                );
                              },
                              child: Text(
                                "Edit",
                                style: kMediumTextStyle.copyWith(
                                  decoration: TextDecoration.underline,
                                  decorationColor: kBlue31,
                                  fontSize: 14.0,
                                  color: kBlue31,
                                ),
                              ),
                            ),
                          ],
                        ),
                        kHeightGap(10.0),
                        profileView.media.isNotEmpty
                            ? GridView.builder(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisSpacing: 5.0,
                                        crossAxisSpacing: 2.0),
                                itemCount: profileView.media.length ?? 0,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  var mediaData = profileView.media[index];
                                  print("mediaData is $mediaData");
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
                              )
                            : const SizedBox(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Button(
              onTap: () async {
                await context.read<ProfileEditProvider>().userOwnProfileApi();
                context
                    .read<ProfileEditProvider>()
                    .callAllCategory()
                    .then((value) async {
                  final data = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PersonalInfoEditScreen(),
                      ));
                  if (data == true) {
                    profileView.userOwnProfileApi();
                  }
                });
              },
              buttonText: AppLocalizations.of(context)?.edit ?? "Edit",
            ),
          ),
        );
      }),
    );
  }

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Get User Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  @override
  void initState() {
    getUserProfile();
    super.initState();
  }

  Future<void> getUserProfile() async {
    await context.read<ProfileEditProvider>().userOwnProfileApi();
  }
}
