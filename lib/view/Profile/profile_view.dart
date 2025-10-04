import 'package:cherlish/Provider/csmProvider.dart';
import 'package:cherlish/Response%20Model/SubscriptionModel.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/view/Auth/change_password.dart';
import 'package:cherlish/view/CMS%20Pages/About/aboutUsView.dart';
import 'package:cherlish/view/CMS%20Pages/Privacy%20Policy/privacy_policy.dart';
import 'package:cherlish/view/Coupon/CouponsView.dart';
import 'package:cherlish/view/Profile/Profile_Edit_Provider/profile_edit_provider.dart';
import 'package:cherlish/view/Profile/personal_info_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:cherlish/widget/notification_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Change Language/languageScreen.dart';
import '../../Netowork Service/apis.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../widget/logoutPopUp.dart';
import '../CMS Pages/TermConditions/termsConditionView.dart';
import '../Coupon/CouponProvider.dart';
import '../DeleteAccount/DeleteAccountView.dart';
import '../Permissions and Preferences/permissionsPreferences_view.dart';
import '../Subscription/subscription_view.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool isTap = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kRedDE,
        automaticallyImplyLeading: false,
        title: Image.asset(kAppWhiteLogo, scale: 10),
        actions: const [
          Padding(
              padding: EdgeInsets.only(right: 15),
              child: NotificationIconWidget()),
        ],
      ),
      body:
          Consumer<ProfileEditProvider>(builder: (context, profileView, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
          child: RefreshIndicator(
            color: kRedE9,
            backgroundColor: kBackground,
            onRefresh: () async {
              await profileView.userOwnProfileApi();
            },
            child: SingleChildScrollView(
              child: Column(
                children: [
                  InkWell(
                    onTap: () async {
                     Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const PersonalInfoScreen()));
                    },
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: kGrayA7)),
                          height: 98,
                          width: 95,
                          child: Image.network(
                            profileView.getOwnProfileModel?.data?.profilePic !=
                                    null
                                ? "${ApiConfig.imageUrl}${profileView.getOwnProfileModel?.data?.profilePic ?? ""}"
                                : "https://usuploads.s3.amazonaws.com/itlearn360/uploads/2018/12/dummy-profile-pic-300x300.jpg",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(3.0),
                          decoration: const BoxDecoration(
                              color: kRedDE, shape: BoxShape.circle),
                          child: const Icon(Icons.edit,
                              size: 20, color: kPureWhite),
                        ),
                      ],
                    ),
                  ),
                  Text(
                      "${profileView.getOwnProfileModel?.data?.firstName ?? "N/A"} "
                      "${profileView.getOwnProfileModel?.data?.lastName ?? "N/A"} "
                      "(${profileView.getOwnProfileModel?.data?.gender?.name?[0] ?? "N/A"}${(profileView.getOwnProfileModel?.data?.age ?? "").toString().isNotEmpty ? "/${profileView.getOwnProfileModel?.data?.age ?? ""}" : ""})",
                      style: kBoldTextStyle.copyWith(
                          color: kBlack12, fontSize: 20.0)),
                  heightGap(2.0),
                  Text(profileView.getOwnProfileModel?.data?.email ?? "N/A",
                      style: kRegularTextStyle.copyWith(
                          color: kGray4A, fontSize: 14.0)),
                  heightGap(2.0),
                  Text(
                      "+(${profileView.getOwnProfileModel?.data?.dialCode ?? "N/A"}) ${profileView.getOwnProfileModel?.data?.mobileNumber ?? "N/A"}",
                      style: kRegularTextStyle.copyWith(
                          color: kGray4A, fontSize: 14.0)),
                  heightGap(12.0),
                  Consumer<ProfileEditProvider>(
                      builder: (context, profileView, child) {
                    print(
                        "gender view ${profileView.getOwnProfileModel?.data?.gender?.id?.toLowerCase()}");
                    return Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: kGrayD9),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(kStar, scale: 3.5),
                                  widthGap(5.0),
                                  Text(
                                    profileView.getOwnProfileModel?.data
                                            ?.package?.subscription?.title ??
                                        "N/A" ??
                                        "",
                                    style: kRegularTextStyle.copyWith(
                                        fontSize: 18),
                                  ),
                                ],
                              ),
                              heightGap(8.0),
                              Text(
                                "${AppLocalizations.of(context)?.valid_until ?? "Valid until"} ${getDateFormatted(profileView.getOwnProfileModel?.data?.package?.endDate.toString() ?? "")}",
                                style: kRegularTextStyle.copyWith(
                                    fontSize: 13, color: kGray4A),
                              ),
                            ],
                          ),
                          // platinum-plan
                          if ((profileView.getOwnProfileModel?.data?.package
                                      ?.subscription?.slug ??
                                  "") !=
                              "platinum-plan")
                            Button(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SubscriptionView(
                                      comeTo: "Profile",
                                      selectedSubscription: Data1.fromJson(
                                          profileView.getOwnProfileModel?.data
                                                  ?.package?.subscription
                                                  ?.toJson() ??
                                              {}),
                                    ),
                                  ),
                                );
                              },
                              buttonText:
                                  AppLocalizations.of(context)?.upgrade ??
                                      "Upgrader",
                              // width: MediaQuery.of(context).size.width / 3,
                            )
                        ],
                      ),
                    );
                  }),
                  heightGap(22.0),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChangePasswordScreen(),
                        ),
                      );
                      /* Navigator.push(
                          context,
                          PageTransition(
                              curve: Curves.linear,
                              type: PageTransitionType.bottomToTop,
                              duration: const Duration(seconds: 2),
                              child: const ChangePasswordScreen()));*/
                    },
                    child: Row(
                      children: [
                        Image.asset(kLock, scale: 4.5),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.change_password ??
                              "Change Password",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                  profileView.getOwnProfileModel?.data?.package?.isPremium ==
                          true
                      ? Column(
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const PermissionsPreferencesView()));
                              },
                              child: Row(
                                children: [
                                  Image.asset(kSetting, scale: 4.5),
                                  widthGap(12.0),
                                  Text(
                                    AppLocalizations.of(context)
                                            ?.permissions_and_preferences ??
                                        "Permissions and Preferences",
                                    style: kRegularTextStyle.copyWith(
                                        fontSize: 15),
                                  ),
                                  const Spacer(),
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    color: kGrayA7,
                                  )
                                ],
                              ),
                            ),
                            heightGap(20.0),
                          ],
                        )
                      : const SizedBox(),
                  InkWell(
                    onTap: () {
                      Share.share("https://cherlish.app");
                    },
                    child: Row(
                      children: [
                        Image.asset(kInvite, scale: 4.5),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.invite_friends ??
                              "Invite Friends",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                  InkWell(
                    onTap: () async {
                      dynamic url =
                          "https://play.google.com/store/apps?hl=en_IN&gl=US";
                      if (await canLaunch(url)) {
                        await launch(url,
                            forceWebView: true, enableJavaScript: true);
                      } else {
                        throw 'Could not launch $url';
                      }
                    },
                    child: Row(
                      children: [
                        Image.asset(kRate, scale: 4.5),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.rate_us_on_app_store ??
                              "Rate us on App Store",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const ChangeLanguageScreen()));
                    },
                    child: Row(
                      children: [
                        Image.asset(kLanguage, scale: 20),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.language ?? "Language",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                  const Divider(),
                  heightGap(20.0),
                  InkWell(
                    onTap: () {
                      context.read<CSMProvider>().aboutUsAPi().then((value) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const AboutUsView()));
                      });
                    },
                    child: Row(
                      children: [
                        Image.asset(kAbout, scale: 4.5),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.about_us ?? "About Us",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                  InkWell(
                    onTap: () {
                      context
                          .read<CSMProvider>()
                          .privacyPolicyAPi()
                          .then((value) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const PrivacyPolicyView()));
                      });
                    },
                    child: Row(
                      children: [
                        Image.asset(kPrivacy, scale: 4.5),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.privacy_policy ??
                              "Privacy Policy",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                  InkWell(
                    onTap: () {
                      context
                          .read<CSMProvider>()
                          .termsConditionsAPi()
                          .then((value) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const TermsConditionsView()));
                      });
                    },
                    child: Row(
                      children: [
                        Image.asset(kTerms, scale: 4.5),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.terms_conditions ??
                              "Terms & Conditions",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                  const Divider(),
                  heightGap(20.0),
                  InkWell(
                    onTap: () {
                      context.read<CouponProvider>().couponList().then((value) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const CouponsView()));
                      });
                    },
                    child: Row(
                      children: [
                        const Icon(
                          Icons.discount_outlined,
                          color: kGray68,
                        ),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.offers ?? "Offers",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const DeleteAccountView()));
                    },
                    child: Row(
                      children: [
                        const Icon(
                          Icons.delete_outline,
                          color: kGray68,
                        ),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.delete_account ??
                              "Delete Account",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                  const Divider(),
                  heightGap(20.0),
                  InkWell(
                    onTap: () {
                      showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return LogoutDialog(
                              titleWidget:
                                  Image.asset(kLogout, width: 100, height: 100),
                              message: AppLocalizations.of(context)
                                      ?.are_you_sure_to_logout_account ??
                                  "Are you sure to LOGOUT Account?",
                              messageStyle: kRegularTextStyle.copyWith(
                                  color: kBlack12, fontSize: 16),
                              onTap: () {
                                profileView.logout();
                              },
                            );
                          });
                    },
                    child: Row(
                      children: [
                        Image.asset(kLogOut, scale: 4.5),
                        widthGap(12.0),
                        Text(
                          AppLocalizations.of(context)?.log_out ?? "Logout",
                          style: kRegularTextStyle.copyWith(fontSize: 15),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: kGrayA7,
                        )
                      ],
                    ),
                  ),
                  heightGap(20.0),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 0), () {
      context.read<ProfileEditProvider>().userOwnProfileApi();
    });
    super.initState();
  }
}
