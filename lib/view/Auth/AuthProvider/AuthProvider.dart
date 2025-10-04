import 'dart:convert';
import 'dart:io';

import 'package:cherlish/main.dart';
import 'package:cherlish/view/Auth/register_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:sms_otp_auto_verify/sms_otp_auto_verify.dart';

import '../../../Netowork Service/api_services.dart';
import '../../../Netowork Service/apis.dart';
import '../../../Netowork Service/local_service/local_config.dart';
import '../../../Response Model/ForgotPasswordModel.dart';
import '../../../Response Model/LoginModel.dart';
import '../../../Response Model/SignUpModel.dart';
import '../../../widget/bottom_nav.dart';
import '../../../widget/loader.dart';
import '../ForgotOtpView.dart';
import '../otp_view.dart';

class AuthProvider extends ChangeNotifier {
  final phoneController = TextEditingController();
  final phoneLoginController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneForgotController = TextEditingController();
  String countryCode = "46";
  String forgotCountryCode = "46";
  String signUpCountryCode = "46";
  SignUpModel? signUpData;
  bool isHide = true;
  bool isRemember = false;

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 2. Login Password Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  LoginModel? loginModel;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 3. Forgot Password Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  ForgotPasswordModel? forgotPasswordModel;

  final ApiServices apiServices = ApiServices();

  Future checkMobileNumber(
      {String type = "phone",
      String? phoneNumber,
      String? dialCode,
      String? email,
      bool isSent = false}) async {
    Map body = {};

    if (type == "email") {
      body = {
        "email": email,
        "type": "email",
      };
    } else {
      body = {
        "mobileNumber": phoneNumber,
        "dialCode": dialCode,
        "type": "phone"
      };
    }
    print(body);

    http.Response? response = await apiServices.callPostApi(
        url: ApiConfig.checkMobileNumber, jsonData: body);
    Map<String, dynamic> resoponseBody = jsonDecode(response?.body ?? "");
    print("resoponseBody is >>> $resoponseBody");
    int status = resoponseBody["status"] ?? 404;
    print("status is $status");
    Fluttertoast.showToast(msg: resoponseBody["message"] ?? "");
    if (status == 200) {
      if (!isSent) {
        Navigator.push(navigator.currentState!.context, MaterialPageRoute(
          builder: (context) {
            return OTPView(
              whereToCome: "editPhoneNumber",
              dilCode: dialCode,
              mobile: phoneNumber,
              type: type,
              email: email,
            );
          },
        ));
      }
    }
    print("response for check mobile number ${response?.body}");
  }

  @override
  void dispose() {
    phoneController.dispose();
    phoneLoginController.dispose();
    passwordController.dispose();
    phoneForgotController.dispose();
    phoneController.clear();
    phoneLoginController.clear();
    passwordController.clear();
    phoneForgotController.clear();
    super.dispose();
  }

  Future<void> forgotPasswordApi() async {
    var appSignatureID =
        Platform.isIOS ? "" : await SmsVerification.getAppSignature();
    if (phoneForgotController.text.isEmpty) {
      Fluttertoast.showToast(msg: 'Please Enter Phone Number.');
    } else {
      Map<String, dynamic> jsonData = {
        "dialCode": forgotCountryCode,
        "mobileNumber": phoneForgotController.text,
        "deviceToken": "${sp?.getString(LocalConfig.fcmToken)}",
        "appSignatureId": appSignatureID
      };
      showLoader(navigator.currentContext!);
      await apiProvider.callForgotPasswordApi(jsonData).then((response) {
        Navigator.pop(navigator.currentContext!);
        if (response.success == true) {
          forgotPasswordModel = response;
          Navigator.push(
            navigator.currentContext!,
            MaterialPageRoute(
              builder: (context) => ForgotOTPView(
                mobile: phoneForgotController.text,
                dilCode: countryCode,
              ),
            ),
          );
        } else {
          Fluttertoast.showToast(msg: response.message ?? "");
        }
      });
    }
  }

  String getDeviceType() {
    String deviceType = Platform.operatingSystem;
    print('Device Type where application is running :: $deviceType');
    return deviceType;
  }

  void getLogInDetails() {
    if (sp?.getBool(LocalConfig.isRemember) == true) {
      isRemember = sp?.getBool(LocalConfig.isRemember) ?? false;
      phoneLoginController.text = sp?.getString(LocalConfig.phoneNumber);
      passwordController.text = sp?.getString(LocalConfig.password);
      countryCode = sp?.getString(LocalConfig.countryCode);
      // notifyListeners();
    }
  }

  bool isValidPhoneNumber(String phoneNumber) {
    return phoneNumber.length >= 8 && phoneNumber.length <= 12;
  }

  Future<bool> login() async {
    bool returnValue = false;
    if (phoneLoginController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_phone_number ??
              'Please Enter Phone Number.');
    } else if (passwordController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_password ??
              'Please Enter Password');
    } else {
      Map<String, dynamic> jsonData = {
        "mobileNumber": phoneLoginController.text.trim(),
        "password": passwordController.text.trim(),
        "deviceToken": "${sp?.getString(LocalConfig.fcmToken)}",
        "dialCode": countryCode,
      };
      showLoader(navigator.currentContext!);
      await apiProvider.callLoginApi(jsonData).then((response) {
        if (response.success == true) {
          loginModel = response;
          sp?.putString(LocalConfig.token, response.data?.token ?? "");
          sp?.putBool(LocalConfig.isLogin, true);
          sp?.putString(LocalConfig.userId, response.data?.user?.id ?? "");
          sp?.putString(
              LocalConfig.profileTag, response.data?.user?.profileType ?? "");
          sp?.putBool(LocalConfig.isPremium,
              response.data?.user?.package?.isPremium ?? false);
          // sp?.putString(
          //   LocalConfig.planType,
          //     response.data?.user?.package?.s
          // );
          // gold-plan
          sp?.putString(
              LocalConfig.userProfile, response.data?.user?.profilePic ?? "");
          sp?.putString(LocalConfig.fullName,
              "${response.data?.user?.firstName} ${response.data?.user?.lastName}");
          if (isRemember) {
            sp?.putString(LocalConfig.phoneNumber, phoneLoginController.text);
            sp?.putString(LocalConfig.countryCode, countryCode ?? "");
            sp?.putString(LocalConfig.password, passwordController.text);
          }
          notifyListeners();
          Navigator.pushAndRemoveUntil(
              navigator.currentContext!,
              MaterialPageRoute(
                builder: (context) => const BottomBarScreen(),
              ),
              (route) => false);
          returnValue = true;
        } else {
          // print("pop");
          Navigator.pop(navigator.currentContext!);
          Fluttertoast.showToast(msg: response.message ?? "");
          returnValue = false;
        }
      }).onError((error, stackTrace) {
        returnValue = false;
      });
    }
    return Future.value(returnValue);
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 1. signUp Password Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤
  Future<void> signUp() async {
    var appSignatureID =
        Platform.isIOS ? "" : await SmsVerification.getAppSignature();
    if (phoneController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_phone_number ??
              'Please Enter Phone Number.');
    } else {
      Map<String, dynamic> jsonData = {
        "dialCode": signUpCountryCode,
        "mobileNumber": phoneController.text,
        "deviceToken": "${sp?.getString(LocalConfig.fcmToken)}",
        "appSignatureId": appSignatureID
      };
      EasyLoading.show();
      await apiProvider.callSignupApi(jsonData).then((response) async {
        EasyLoading.dismiss();
        if (response.success == true) {
          signUpData = response;
          Navigator.push(
            navigator.currentContext!,
            MaterialPageRoute(
              builder: (context) => OTPView(
                mobile: phoneController.text,
                whereToCome: 'Signup',
                dilCode: signUpCountryCode,
              ),
            ),
          );
          Fluttertoast.showToast(msg: response.message ?? "");
        } else {
          Fluttertoast.showToast(msg: response.message ?? "");
        }
      }).whenComplete(() {
        EasyLoading.dismiss();
      });
    }
  }

  Future socialSignUp({
    LoginResult? loginResult,
    bool isInstagramLogin = false,
    String? firstName,
    String? socialid,
  }) async {
    Map<String, dynamic> userDetailsMap = {};
    try {
      userDetailsMap = await FacebookAuth.instance.getUserData();
    } catch (e) {}

    Map<String, dynamic> body = {
      "email": isInstagramLogin ? "" : userDetailsMap['email'] ?? "",
      "firstName": firstName ?? userDetailsMap['name'] ?? "",
      "lastName": "",
      "type": "User",
      "loginType": isInstagramLogin ? "Instagram" : "Facebook",
      "deviceToken": "${sp?.getString(LocalConfig.fcmToken)}",
      "socialId": socialid ?? userDetailsMap['id'] ?? "",
      "voipToken": ""
    };
    showLoader(navigator.currentContext!);

    try {
      await apiProvider.callSocialLoginApi(body).then((response) async {
        showLoader(navigator.currentContext!);
        print("response.success is >> ${response.success}");
        if (response.success == true) {
          sp?.putString(LocalConfig.token, response.data?.token ?? "");
          sp?.putBool(LocalConfig.isLogin, true);
          sp?.putString(LocalConfig.userId, response.data?.user?.id ?? "");
          sp?.putString(
              LocalConfig.profileTag, response.data?.user?.profileType ?? "");
          sp?.putBool(LocalConfig.isPremium,
              response.data?.user?.package?.isPremium ?? false);
          sp?.putString(
              LocalConfig.userProfile, response.data?.user?.profilePic ?? "");
          sp?.putString(LocalConfig.fullName,
              "${response.data?.user?.firstName} ${response.data?.user?.lastName}");
          if (isRemember) {
            sp?.putString(LocalConfig.phoneNumber, phoneLoginController.text);
            sp?.putString(LocalConfig.countryCode, countryCode ?? "");
            sp?.putString(LocalConfig.password, passwordController.text);
          }
          notifyListeners();

          print("response.status is ${response.status}");

          if (response.status == 201) {
            Navigator.pushAndRemoveUntil(
                navigator.currentContext!,
                MaterialPageRoute(
                  builder: (context) => const RegisterView(),
                ),
                (route) => false);
          } else {
            Navigator.pushAndRemoveUntil(
                navigator.currentContext!,
                MaterialPageRoute(
                  builder: (context) => const BottomBarScreen(),
                ),
                (route) => false);
          }
        } else {
          Fluttertoast.showToast(msg: response.message ?? "");
        }
      }).onError((error, stackTrace) {
        print("error is >>> $error  and stackTrace $stackTrace");
        showLoader(navigator.currentContext!);
      });
    } catch (e) {
      print("error is $e");
    }
  }
}
