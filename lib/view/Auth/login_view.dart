import 'dart:developer';
import 'dart:io';

import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/app_images.dart';
import 'package:cherlish/utils/size_gap.dart';
import 'package:cherlish/view/Auth/AuthProvider/AuthProvider.dart';
import 'package:cherlish/view/Auth/AuthRepository/auth_repository.dart';
import 'package:cherlish/view/Auth/ForgotPasswordPhoneView.dart';
import 'package:cherlish/view/Auth/signup_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../function/location.dart';
import '../../main.dart';
import '../../utils/text_style.dart';
import '../../widget/outline_input_filed.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  DateTime? currentBackPressTime;
  late MapController mapController;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
        backgroundColor: kBackground,
        body: Consumer<AuthProvider>(builder: (context, loginValue, child) {
          return SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //// kHeightGap(20.0),
                  Center(
                    child: Image.asset(
                      kAppRedLogo,
                      scale: 5,
                    ),
                  ),
                  kHeightGap(40.0),
                  Text(
                    // "mobile_number",
                    AppLocalizations.of(context)?.mobile_number ?? "",
                    style: kRegularTextStyle.copyWith(fontSize: 13),
                  ),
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
                                loginValue.countryCode = country.phoneCode;
                                sp?.putString(LocalConfig.countryCode,
                                    loginValue.countryCode);
                                sp?.get(LocalConfig.countryCode);
                                print(
                                    " sp?.get(LocalConfig.countryCode)------->${sp?.get(LocalConfig.countryCode)}");
                                log("County code ${loginValue.countryCode}");
                                setState(() {});
                              },
                            );
                          },
                          child: Row(
                            children: [
                              kWidthGap(10.0),
                              Text(
                                "+${loginValue.countryCode}",
                                style: kRegularTextStyle.copyWith(
                                    fontSize: 14, color: kGray68),
                              ),
                              const Icon(
                                Icons.keyboard_arrow_down_outlined,
                                color: kGray68,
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
                            controller: loginValue.phoneLoginController,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(12),
                              // Maximum length
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'^\d{0,12}$')),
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
                                    "";
                              } else if (value.length < 8 ||
                                  value.length > 12) {
                                return AppLocalizations.of(context)
                                        ?.mobile_number_should_be_between_8_and_12_digits ??
                                    "";
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              counterText: '',
                              // To hide the counter text
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 10.0),
                              hintText:
                                  AppLocalizations.of(context)?.mobile_number ??
                                      "",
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
                  Text(
                    AppLocalizations.of(context)?.password ?? "",
                    style: kRegularTextStyle.copyWith(fontSize: 13),
                  ),
                  kHeightGap(4.0),
                  OutlineInputField(
                    controller: loginValue.passwordController,
                    hintText: AppLocalizations.of(context)?.password ?? "",
                    obscureText: loginValue.isHide,
                    suffix: loginValue.isHide
                        ? GestureDetector(
                            onTap: () {
                              setState(() {
                                loginValue.isHide = !loginValue.isHide;
                              });
                            },
                            child: const Icon(Icons.visibility_off_outlined))
                        : GestureDetector(
                            onTap: () {
                              setState(() {
                                loginValue.isHide = !loginValue.isHide;
                              });
                            },
                            child: const Icon(Icons.remove_red_eye_outlined,
                                color: kGray68),
                          ),
                  ),
                  kHeightGap(12.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 20.0,
                            height: 20.0,
                            child: Checkbox(
                                side: const BorderSide(color: kGray68),
                                activeColor: kRedDE,
                                value: loginValue.isRemember,
                                onChanged: (value) {
                                  loginValue.isRemember = value!;
                                  sp?.putBool(LocalConfig.isRemember,
                                      loginValue.isRemember);
                                  sp?.putString(LocalConfig.phoneNumber,
                                      loginValue.phoneLoginController.text);
                                  sp?.putString(LocalConfig.password,
                                      loginValue.passwordController.text);
                                  setState(() {});
                                }),
                          ),
                          const SizedBox(
                            width: 10.0,
                          ),
                          FittedBox(
                            child: Text(
                              AppLocalizations.of(context)?.remember_me ?? "",
                              style: kRegularTextStyle.copyWith(
                                fontSize: 14.0,
                                color: kBlack12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const ForgotPasswordPhoneView()));
                        },
                        child: Text(
                          AppLocalizations.of(context)?.forgot_password ?? "",
                          style: kRegularTextStyle.copyWith(
                              fontSize: 14.0,
                              color: kBlue31,
                              decorationColor: kBlue31,
                              decoration: TextDecoration.underline),
                        ),
                      ),
                    ],
                  ),
                  kHeightGap(24.0),
                  Button(
                    onTap: () async {
                      await loginValue.login().then((value) async {
                        print("login success is >> $value");
                        if (value) {
                          mapController.getLocation().then((value) {
                            print(
                                "value is ${value?.latitude} and ${value?.longitude}");
                            mapController.popGetLocation();
                          });
                        }
                      });
                    },
                    buttonText: AppLocalizations.of(context)?.login ?? "",
                  ),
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
                        "${AppLocalizations.of(context)?.dont_have_an_account ?? ""} ",
                        style: kRegularTextStyle.copyWith(
                            color: kBlack12, fontSize: 14),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const SignUpView()),
                              (route) => false);
                        },
                        child: Text(
                          AppLocalizations.of(context)?.register ?? "",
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
            ),
          );
        }),
      ),
    );
  }

  @override
  void initState() {
    mapController = Provider.of(context, listen: false);
    context.read<AuthProvider>().getLogInDetails();
    super.initState();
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
