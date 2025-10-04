import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:cherlish/Response%20Model/ForgotVerifyOtpModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/view/Auth/SetNewPasswordView.dart';
import 'package:cherlish/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sms_otp_auto_verify/sms_otp_auto_verify.dart';

import '../../Response Model/ForgotPasswordModel.dart';
import '../../main.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/loader.dart';

class ForgotOTPView extends StatefulWidget {
  final String? mobile;
  final String? dilCode;

  const ForgotOTPView({
    super.key,
    this.mobile,
    this.dilCode,
  });

  @override
  State<ForgotOTPView> createState() => _ForgotOTPViewState();
}

class _ForgotOTPViewState extends State<ForgotOTPView> {
  final int _otpCodeLength = 4;
  String _otpCode = "";
  final intRegex = RegExp(r'\d+', multiLine: true);
  TextEditingController textEditingController = TextEditingController(text: "");

  var countdown = 0;

  bool resend = false;
  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 2. Verify otp Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  ForgotVerifyOtpModel? forgotVerifyOtpModel;

  ForgotPasswordModel? forgotPasswordModel;

  // Todo: Auto Fill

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
            Text(
                AppLocalizations.of(context)?.otp_verification ??
                    "OTP Verification!",
                style: kRegularTextStyle.copyWith(fontSize: 24, color: kRedDE)),
            kHeightGap(20.0),
            Row(
              children: [
                Flexible(
                  child: Text(
                      "${AppLocalizations.of(context)?.we_sent_your_otp_on ?? "We’ve sent your OTP on "} ",
                      style: kRegularTextStyle.copyWith(
                          fontSize: 16, color: kBlack12)),
                ),
                Text("(+${widget.dilCode}) ${widget.mobile}",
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
                await forgotVerifyOTP();
              },
              buttonText: AppLocalizations.of(context)?.verify ?? "Verify",
            ),
            kHeightGap(16.0),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppLocalizations.of(context)?.dont_receive_a_otp ?? "",
                  style:
                      kRegularTextStyle.copyWith(color: kBlack12, fontSize: 14),
                ),
                resend
                    ? GestureDetector(
                        onTap: () {
                          forgotPasswordApi().then((value) {
                            log(value.toString());
                            if (value == true) {
                              startCountdown();
                            } else {}
                          });
                        },
                        child: Text(
                          AppLocalizations.of(context)?.resend ?? "",
                          style: kRegularTextStyle.copyWith(
                              color: kBlue31,
                              decoration: TextDecoration.underline,
                              decorationColor: kBlue31,
                              fontSize: 14),
                        ),
                      )
                    : Text(
                        ' 00 : ${countdown.toString().padLeft(2, '0')}',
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
        "appSignatureId": appSignatureID
      };
      showLoader(context);
      await apiProvider.callForgotPasswordApi(jsonData).then((response) {
        Navigator.pop(context);
        if (response.success == true) {
          forgotPasswordModel = response;
          _startListeningSms();
          otpResend = true;
        } else {
          otpResend = false;
        }
        Fluttertoast.showToast(msg: response.message ?? "");
      });
    }
    return otpResend;
  }

  Future<void> forgotVerifyOTP() async {
    if (textEditingController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(context)?.please_enter_otp ??
              "Please Enter OTP.");
    } else {
      showLoader(context);
      Map<String, dynamic> jsonData = {
        "dialCode": widget.dilCode,
        "mobileNumber": widget.mobile,
        "otp": textEditingController.text,
      };
      await apiProvider.callForgotVerifyOtpApi(jsonData).then((response) {
        Navigator.pop(context);
        if (response.success == true) {
          forgotVerifyOtpModel = response;

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SetNewPasswordView(
                mobile: widget.mobile,
                dilCode: widget.dilCode,
              ),
            ),
          );
          Fluttertoast.showToast(msg: response.message ?? "");
        } else {
          Fluttertoast.showToast(msg: response.message ?? "");
          print("object-------->${response.message}");
        }
      });
    }
  }

  @override
  void initState() {
    startCountdown();
    _startListeningSms();
    super.initState();
  }

  // Todo: Auto Fill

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
      setState(() {});
    });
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

  // Todo  listen sms
  void _startListeningSms() {
    SmsVerification.startListeningSms().then((message) {
      setState(() {
        _otpCode = SmsVerification.getCode(message, intRegex);
        textEditingController.text = _otpCode;
        _onOtpCallBack(_otpCode, true);
      });
    });
  }

  void _verifyOtpCode() {
    FocusScope.of(context).requestFocus(FocusNode());
    forgotVerifyOTP();
    log("Verification OTP Code $_otpCode Success");
  }
}
