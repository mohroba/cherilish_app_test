import 'dart:developer';
import 'dart:io';

import 'package:cherlish/Change%20Language/languageScreen.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/app_images.dart';
import 'package:cherlish/utils/size_gap.dart';
import 'package:cherlish/view/Auth/AuthProvider/AuthProvider.dart';
import 'package:cherlish/view/Auth/AuthRepository/auth_repository.dart';
import 'package:cherlish/view/Auth/login_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../main.dart';
import '../../utils/text_style.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 1. SignUp Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  DateTime? currentBackPressTime;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: SizedBox(
        child: Scaffold(
          backgroundColor: kBackground,
          body: Consumer<AuthProvider>(builder: (context, signUp, child) {
            return Padding(
              padding: const EdgeInsets.all(24.0).copyWith(top: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const ChangeLanguageScreen(
                                      isFromSignUp: true,
                                    )));
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Image.asset(
                            kLanguage,
                            scale: 20,
                            color: kRedDE,
                          ),
                          widthGap(12.0),
                          Text(
                            AppLocalizations.of(context)?.language ??
                                "Language",
                            style: kRegularTextStyle.copyWith(
                                fontSize: 15, color: kRedDE),
                          ),
                        ],
                      ),
                    ),
                  ),
                  kHeightGap(4.0),
                  Center(
                    child: Image.asset(
                      kAppRedLogo,
                      scale: 6,
                    ),
                  ),
                  kHeightGap(20.0),
                  Text(AppLocalizations.of(context)?.sign_up ?? "Sign up",
                      style: kRegularTextStyle.copyWith(
                          fontSize: 24, color: kRedDE)),
                  kHeightGap(24.0),
                  Text(
                      AppLocalizations.of(context)?.mobile_number ??
                          'Mobile Number',
                      style: kRegularTextStyle.copyWith(
                          fontSize: 13, color: kBlack12)),
                  kHeightGap(4.0),
                  Container(
                    height: 48.0,
                    padding: const EdgeInsets.all(5.0),
                    decoration: BoxDecoration(
                      color: kPureWhite,
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: kGrayD9,
                        width: 1.0,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            showCountryPicker(
                              context: context,
                              countryListTheme: const CountryListThemeData(
                                flagSize: 25,
                                backgroundColor: Colors.white,
                              ),
                              showPhoneCode: true,
                              onSelect: (Country country) {
                                log('Select country: ${country.displayName}');
                                signUp.signUpCountryCode = country.phoneCode;
                                sp?.putString(LocalConfig.countryCode,
                                    signUp.signUpCountryCode);
                                sp?.get(LocalConfig.countryCode);
                                print(
                                    " sp?.get(LocalConfig.countryCode)------->${sp?.get(LocalConfig.countryCode)}");
                                print(
                                    "sp?.putString(LocalConfig.countryCode, countryCode)${sp?.putString(LocalConfig.countryCode, signUp.signUpCountryCode)}");

                                log("County code ${signUp.signUpCountryCode}");
                                setState(() {});
                              },
                            );
                          },
                          child: Row(
                            children: [
                              kWidthGap(10.0),
                              Text(
                                "+${signUp.signUpCountryCode}",
                                style: kRegularTextStyle.copyWith(
                                    fontSize: 14, color: kGray68),
                              ),
                              InkWell(
                                onTap: () {
                                  showCountryPicker(
                                    context: context,
                                    countryListTheme:
                                        const CountryListThemeData(
                                      flagSize: 25,
                                      backgroundColor: Colors.white,
                                    ),
                                    showPhoneCode: true,
                                    onSelect: (Country country) {
                                      log('Select country: ${country.displayName}');
                                      signUp.signUpCountryCode =
                                          country.phoneCode;
                                      sp?.putString(LocalConfig.countryCode,
                                          signUp.signUpCountryCode);
                                      sp?.get(LocalConfig.countryCode);
                                      print(
                                          " sp?.get(LocalConfig.countryCode)------->${sp?.get(LocalConfig.countryCode)}");
                                      print(
                                          "sp?.putString(LocalConfig.countryCode, countryCode)${sp?.putString(LocalConfig.countryCode, signUp.signUpCountryCode)}");

                                      log("County code ${signUp.signUpCountryCode}");
                                      setState(() {});
                                    },
                                  );
                                },
                                child: const Icon(
                                  Icons.keyboard_arrow_down_outlined,
                                  color: kGray68,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(top: 5.0, bottom: 5.0),
                                child: VerticalDivider(
                                  thickness: 1.0,
                                  color: kGray68,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: signUp.phoneController,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(13),
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'^\d{0,13}$')),
                            ],
                            cursorColor: kGray68,
                            keyboardType: TextInputType.phone,
                            style: kRegularTextStyle.copyWith(
                              fontSize: 16.0,
                              color: kBlack12,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)
                                        ?.please_enter_a_mobile_number ??
                                    'Please Enter a Mobile Number';
                              } else if (value.length < 7 ||
                                  value.length > 13) {
                                return AppLocalizations.of(context)
                                        ?.mobile_number_should_be_between_8_and_12_digits ??
                                    'Mobile number should be between 7 to 13 digits';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              counterText: '', // To hide the counter text
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 10.0),
                              hintText:
                                  AppLocalizations.of(context)?.mobile_number ??
                                      'Mobile Number',
                              hintStyle: kRegularTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kGray68,
                              ),
                              border: const OutlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  kHeightGap(24.0),
                  Button(
                      onTap: () async {
                        await signUp.signUp();
                      },
                      buttonText:
                          AppLocalizations.of(context)?.create_an_account ??
                              "Create an account"),
                  kHeightGap(16.0),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                          height: 1,
                          width: 85,
                          decoration: const BoxDecoration(color: kGrayA7)),
                      kWidthGap(10.0),
                      Text(AppLocalizations.of(context)?.or ?? "or",
                          style: kRegularTextStyle.copyWith(
                              color: kBlack12, fontSize: 14)),
                      kWidthGap(10.0),
                      Container(
                          height: 1,
                          width: 85,
                          decoration: const BoxDecoration(color: kGrayA7)),
                    ],
                  ),
                  kHeightGap(16.0),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                          onTap: () async {
                            await AuthReposity.getToken("1019728786494620",
                                    "8784625f29161663b9451c13247a4941")
                                .then((value) {
                              if (value.id != null && value.username != null) {
                                context.read<AuthProvider>().socialSignUp(
                                    firstName: value.username,
                                    socialid: value.id,
                                    isInstagramLogin: true);
                              }
                            });
                          },
                          child: Image.asset(kInstagramLogo, scale: 4)),
                      kWidthGap(24.0),
                      InkWell(
                          onTap: () async {
                            await AuthReposity.facebookLoginFun().then((value) {
                              if (value != null) {
                                context
                                    .read<AuthProvider>()
                                    .socialSignUp(loginResult: value);
                              }
                            });
                          },
                          child: Image.asset(kTikTokLogo, scale: 4)),
                      Platform.isIOS ? kWidthGap(24.0) : const SizedBox(),
                      Platform.isIOS
                          ? Image.asset(kAppleLogo, scale: 4)
                          : const SizedBox(),
                    ],
                  ),
                  kHeightGap(16.0),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${AppLocalizations.of(context)?.do_you_have_account ?? "do you already have an account? Login "} ",
                        style: kRegularTextStyle.copyWith(
                            color: kBlack12, fontSize: 14),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const LoginView()),
                              (route) => false);
                        },
                        child: Text(
                          AppLocalizations.of(context)?.login_capital ??
                              "Login",
                          style: kRegularTextStyle.copyWith(
                              color: kBlue31,
                              decoration: TextDecoration.underline,
                              decorationColor: kBlue31,
                              fontSize: 14),
                        ),
                      )
                    ],
                  )
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
      currentBackPressTime = now;
      Fluttertoast.showToast(
        msg: AppLocalizations.of(context)?.please_click_back_again_to_exit ??
            'Please click back again to exit',
      );
      return Future.value(false);
    }
    return Future.value(true);
  }
}
