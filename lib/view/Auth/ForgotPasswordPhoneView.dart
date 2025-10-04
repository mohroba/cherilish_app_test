import 'dart:developer';

import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/size_gap.dart';
import 'package:cherlish/view/Auth/AuthProvider/AuthProvider.dart';
import 'package:cherlish/widget/button.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../main.dart';
import '../../utils/app_images.dart';
import '../../utils/text_style.dart';

class ForgotPasswordPhoneView extends StatefulWidget {
  const ForgotPasswordPhoneView({super.key});

  @override
  State<ForgotPasswordPhoneView> createState() =>
      _ForgotPasswordPhoneViewState();
}

class _ForgotPasswordPhoneViewState extends State<ForgotPasswordPhoneView> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Consumer<AuthProvider>(builder: (context, forgotValue, child) {
        return Scaffold(
          backgroundColor: kBackground,
          body: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // kHeightGap(20.0),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Image.asset(
                    kBackLogo,
                    scale: 5,
                  ),
                ),
                kHeightGap(20.0),
                Text(AppLocalizations.of(context)?.forgot ?? "",
                    style: kRegularTextStyle.copyWith(
                        fontSize: 24, color: kRedDE)),
                kHeightGap(24.0),
                Text(AppLocalizations.of(context)?.mobile_number ?? "",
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
                      kWidthGap(10.0),
                      Text(
                        "+${forgotValue.forgotCountryCode}",
                        style: kRegularTextStyle.copyWith(
                            fontSize: 14, color: kGray68),
                      ),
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
                              forgotValue.forgotCountryCode = country.phoneCode;
                              sp?.putString(LocalConfig.countryCode,
                                  forgotValue.forgotCountryCode);
                              sp?.get(LocalConfig.countryCode);
                              print(
                                  " sp?.get(LocalConfig.countryCode)------->${sp?.get(LocalConfig.countryCode)}");
                              log("County code ${forgotValue.forgotCountryCode}");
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
                      Expanded(
                        child: TextFormField(
                          controller: forgotValue.phoneForgotController,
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
                            } else if (value.length < 8 || value.length > 12) {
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
                kHeightGap(24.0),
                Button(
                    /* onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const OTPView()));
                      },*/
                    onTap: () async {
                      await forgotValue.forgotPasswordApi();
                    },
                    buttonText: AppLocalizations.of(context)?.send_otp ?? ""),

                kHeightGap(16.0),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.back_to ?? "Back to "} ",
                      style: kRegularTextStyle.copyWith(
                          color: kBlack12, fontSize: 14),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        AppLocalizations.of(context)?.login ?? "",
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
    );
  }
}
