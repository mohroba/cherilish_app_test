import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cherlish/Response%20Model/VerifyOtpSignUpModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/view/Auth/AuthProvider/AuthProvider.dart';
import 'package:cherlish/view/Auth/set_password_view.dart';
import 'package:cherlish/view/Profile/Profile_Edit_Provider/profile_edit_provider.dart';
import 'package:cherlish/view/Profile/personal_info_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:sms_otp_auto_verify/sms_otp_auto_verify.dart';

import '../../Netowork Service/api_services.dart';
import '../../Netowork Service/apis.dart';
import '../../Netowork Service/local_service/local_config.dart';
import '../../Response Model/SignUpModel.dart';
import '../../main.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/loader.dart';

class OTPView extends StatefulWidget {
  final String? whereToCome;
  final String? mobile;
  final String? dilCode;
  final String? type;
  final String? email;

  const OTPView(
      {super.key,
      this.whereToCome,
      this.mobile,
      this.dilCode,
      this.email,
      this.type = "phone"});

  @override
  State<OTPView> createState() => _OTPViewState();
}

class _OTPViewState extends State<OTPView> {
  var countdown = 0;
  bool resend = false;
  final int _otpCodeLength = 4;
  String _otpCode = "";
  final intRegex = RegExp(r'\d+', multiLine: true);
  TextEditingController textEditingController = TextEditingController(text: "");

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 2. Verify otp Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  VerifyOtpSignUpModel verifyOtpSignUpModel = VerifyOtpSignUpModel();

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 1. Forgot Password Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  SignUpModel? signUpData;

  final ApiServices apiServices = ApiServices();

  BoxDecoration get _pinPutDecoration {
    return BoxDecoration(
        color: kPureWhite,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: kGrayD9,
          width: 1.0,
        ));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        child: Scaffold(
      backgroundColor: kBackground,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                kAppRedLogo,
                scale: 6,
              ),
            ),
            kHeightGap(40.0),
            Text(
                AppLocalizations.of(context)?.otp_verification ??
                    "OTP Verification",
                style: kRegularTextStyle.copyWith(fontSize: 24, color: kRedDE)),
            kHeightGap(10.0),
            Row(
              children: [
                Flexible(
                  child: Text(
                      "${AppLocalizations.of(context)?.we_sent_your_otp_on ?? "We’ve sent your OTP on "} ",
                      style: kRegularTextStyle.copyWith(
                          fontSize: 16, color: kBlack12)),
                ),
                if (widget.type == "phone")
                  Text(" (+${widget.dilCode}) ${widget.mobile}",
                      style: kRegularTextStyle.copyWith(
                          fontSize: 16, color: kBlue31))
                else
                  Text("${widget.email}",
                      style: kRegularTextStyle.copyWith(
                          fontSize: 16, color: kBlue31)),
              ],
            ),
            kHeightGap(20.0),
            TextFieldPin(
                textController: textEditingController,
                autoFocus: true,
                codeLength: _otpCodeLength,
                alignment: MainAxisAlignment.center,
                defaultBoxSize: 46.0,
                margin: 10,
                selectedBoxSize: 46.0,
                textStyle: const TextStyle(fontSize: 16),
                defaultDecoration: _pinPutDecoration.copyWith(
                  border: Border.all(
                    color: Theme.of(context).primaryColor.withOpacity(0.6),
                  ),
                ),
                selectedDecoration: _pinPutDecoration,
                onChange: (code) async {
                  _onOtpCallBack(code, false);
                }),
            kHeightGap(24.0),
            Button(
              onTap: () async {
                if (widget.whereToCome == "editPhoneNumber") {
                  verifyOTPForEditMobileNumber(type: widget.type ?? "");
                  return;
                }
                await verifyOTP();
              },
              buttonText: AppLocalizations.of(context)?.verify ?? "Verify",
            ),
            kHeightGap(16.0),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppLocalizations.of(context)?.dont_receive_a_otp ??
                      "Don’t have an account? ",
                  style:
                      kRegularTextStyle.copyWith(color: kBlack12, fontSize: 14),
                ),
                resend
                    ? GestureDetector(
                        onTap: () {
                          if (widget.whereToCome == "editPhoneNumber") {
                            context.read<AuthProvider>().checkMobileNumber(
                                isSent: true,
                                dialCode: widget.dilCode,
                                email: widget.email,
                                phoneNumber: widget.mobile,
                                type: widget.type ?? "");
                            return;
                          }

                          forgotPasswordApi().then((value) {
                            log(value.toString());
                            if (value == true) {
                              startCountdown();
                            } else {}
                          });
                        },
                        child: Text(
                          AppLocalizations.of(context)?.resend ?? "Resend",
                          style: kRegularTextStyle.copyWith(
                              color: kBlue31,
                              decoration: TextDecoration.underline,
                              decorationColor: kBlue31,
                              fontSize: 14),
                        ),
                      )
                    : Text(
                        '00 : ${countdown.toString().padLeft(2, '0')}',
                        style: kRegularTextStyle.copyWith(color: kBlue31),
                      ),
              ],
            )
          ],
        ),
      ),
    ));
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  Future<bool?> forgotPasswordApi() async {
    var appSignatureID =
        Platform.isIOS ? "" : await SmsVerification.getAppSignature();
    bool? otpResend;

    {
      Map<String, dynamic> jsonData = {
        "dialCode": widget.dilCode,
        "mobileNumber": widget.mobile,
        "deviceToken": "fvnfm",
        "appSignatureId": appSignatureID,
      };
      showLoader(context);
      await apiProvider.callSignupApi(jsonData).then((response) {
        Navigator.pop(context);
        if (response.success == true) {
          signUpData = response;
          _startListeningSms();
          final signCode = appSignatureID;
          print(signCode);
          otpResend = true;
          Fluttertoast.showToast(msg: response.message ?? "");
        } else {
          otpResend = false;
        }
      });
    }
    return otpResend;
  }

  @override
  void initState() {
    startCountdown();
    _getSignatureCode();

    /// uncomment after work done
    _startListeningSms();
    super.initState();
  }

  void startCountdown() {
    countdown = 60;
    resend = false;
    const duration = Duration(seconds: 1);
    Timer.periodic(duration, (Timer timer) {
      if (countdown == 0) {
        resend = true;
        timer.cancel();
      } else {
        countdown--;
      }
      setState(() {
        print("set state");
      });
    });
  }

  Future<void> verifyOTP() async {
    ProfileEditProvider profileEditProvider =
        Provider.of(context, listen: false);
    if (textEditingController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(context)?.please_enter_otp ??
              'Please Enter OTP.');
    } else {
      showLoader(context);
      if (widget.whereToCome != null) {
        Map<String, dynamic> jsonData = {
          "dialCode": widget.dilCode,
          "mobileNumber": widget.mobile,
          "otp": textEditingController.text,
        };
        await apiProvider.callVerifySignupOtpApi(jsonData).then((response) {
          Navigator.pop(context);

          if (response.success == true) {
            verifyOtpSignUpModel = response;
            profileEditProvider.updateGmailVerified(true);
            setState(() {
              sp?.putString(LocalConfig.token, response.data?.token ?? "");
            });
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const SetPasswordView()));
          } else {
            Fluttertoast.showToast(msg: response.message ?? "");
            textEditingController.clear();
            print("object-------->${response.message}");
          }
        });
      }
    }
  }

  Future<void> verifyOTPForEditMobileNumber({
    String type = "phone",
  }) async {
    if (textEditingController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(context)?.please_enter_otp ??
              'Please Enter OTP.');
    } else {
      showLoader(context);
      if (widget.whereToCome != null) {
        Map<String, dynamic> jsonData = {
          "dialCode": widget.dilCode,
          "mobileNumber": widget.mobile,
          "type": type,
          "otp": textEditingController.text,
          "email": widget.email
        };

        http.Response? response = await apiServices.callPostApi(
            url: ApiConfig.verifyOtpForEditContact, jsonData: jsonData);
        Map<String, dynamic> resoponseBody = jsonDecode(response?.body ?? "");
        print("resoponseBody is >>> $resoponseBody");
        int status = resoponseBody["status"] ?? 404;
        print("status is $status");
        Fluttertoast.showToast(msg: resoponseBody["message"] ?? "");
        if (status == 200) {
          Navigator.pop(navigator.currentState!.context);
          print("navigate to info screen");
          // ignore: use_build_context_synchronously
          Navigator.pushReplacement(navigator.currentState!.context,
              MaterialPageRoute(
            builder: (context) {
              return const PersonalInfoScreen();
            },
          ));
        } else {
          Navigator.pop(context);
        }

        // await apiProvider.callVerifySignupOtpApi(jsonData).then((response) {
        //   Navigator.pop(context);
        //   if (response.success == true) {
        //     verifyOtpSignUpModel = response;
        //     setState(() {
        //       sp?.putString(LocalConfig.token, response.data?.token ?? "");
        //     });
        //     Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //             builder: (context) => const SetPasswordView()));
        //   } else {
        //     Fluttertoast.showToast(msg: response.message ?? "");
        //     textEditingController.clear();
        //     print("object-------->${response.message}");
        //   }
        // });
      }
    }
  }

  void _onOtpCallBack(String otpCode, bool isAutofill) {
    setState(() {
      _otpCode = otpCode;
      if (otpCode.length == _otpCodeLength && isAutofill) {
        _verifyOtpCode();
      } else if (otpCode.length == _otpCodeLength && !isAutofill) {
      } else {}
    });
  }

  Future<void> _getSignatureCode() async {
    // String? signature = await SmsVerification.getAppSignature();
    // print("signature $signature");
  }

  // Todo  listen sms
  Future<void> _startListeningSms() async {
    await SmsVerification.startListeningSms().then((message) {
      print("message is $message");
      setState(() {
        _otpCode = SmsVerification.getCode(message, intRegex);
        textEditingController.text = _otpCode;
        _onOtpCallBack(_otpCode, true);
      });
    }).onError((error, stackTrace) {
      print("error >>> $stackTrace error $error");
    }).whenComplete(() {
      print("completed");
    });
  }

  Future<void> _verifyOtpCode() async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (widget.whereToCome == "editPhoneNumber") {
      verifyOTPForEditMobileNumber(type: widget.type ?? "");
      return;
    }
    await verifyOTP();

    log("Verification OTP Code $_otpCode Success");
    setState(() {});
  }
}
