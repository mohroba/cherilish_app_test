import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../main.dart';
import '../view/onboarding/onboarding_view.dart';
import '../widget/popup_dilog.dart';
import 'apis.dart';
import 'local_service/local_config.dart';

class ApiServices {
  Future<bool> checkInternet() async {
    try {
      final response = await http.get(Uri.parse("https://www.google.com"));
      if (response.statusCode == 200) {
        return true;
      } else {
        showDialog(
            barrierDismissible: false,
            context: navigator.currentContext!,
            builder: (context) => PopUp(
                onTap: () {
                  Navigator.pop(context);
                },
                message: AppLocalizations.of(context)?.check_your_internet_connection_and_try_again??'Check your internet connection and try again !',
                popupType: PopupType.noInternet));
        return false;
      }
    } catch (e) {
      showDialog(
          barrierDismissible: false,
          context: navigator.currentContext!,
          builder: (context) => PopUp(
              onTap: () {
                Navigator.pop(context);
              },
              message: AppLocalizations.of(context)?.check_your_internet_connection_and_try_again??'Check your internet connection and try again !',
              popupType: PopupType.noInternet));
      return false;
    }
  }

  Future<http.Response?> callPostApi({
    required String url,
    required dynamic jsonData,
  }) async {
    final isInternet = await checkInternet();
    http.Response? response;
    Map<String,String> headers=<String, String>{
      'Content-Type': 'application/json',
      'device_type': 'mobile',
      "locale": "${sp?.getString(LocalConfig.languageCode)}",
      'Authorization': "Bearer ${sp?.getString(LocalConfig.token) ?? " "}",
    };
    try {
      if (!isInternet) {
        var result = await showDialog(
            barrierDismissible: false,
            context: navigator.currentContext!,
            builder: (context) => PopUp(
                onTap: () {
                  Navigator.pop(context);
                },
                message: AppLocalizations.of(context)?.check_your_internet_connection_and_try_again??'Check your internet connection and try again !',
                popupType: PopupType.noInternet));
        return result;
      }
      response = await http.post(
        Uri.parse(url),
        headers:headers,
        body: jsonEncode(jsonData),
      );
    } on SocketException {
      rethrow;
    } catch (e) {
      log(e.toString());
    }
    log('URL >>>>>>>>>>>>>>>>>>>>>>>>>>>> $url');
    log("header >>>>>>>>>>>>>>>>>> $headers");
    log('Token >>>>>>>>>>>>>>>>>>>>>>>>>>>> ${sp?.getString(LocalConfig.token) ?? " "}');
    log('BODY >>>>>>>>>>>>>>>>>>>>>>>>>>>> $jsonData');
    log('statusCode >>>>>>>>>>>>>>>>>>>>>>>>>>>> ${response!.statusCode}');
    log(response.body.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      log("Response Body >>>>>>>>>>>>>>>>>>>>>>>> ${response.body.toString()}");
    } else if (response.statusCode == 400) {
      log("Bad Request: ${response.body.toString()}");
    } else if (response.statusCode == 401) {
      await sp?.removeUserInfo();
      Navigator.pushAndRemoveUntil(
          navigator.currentContext!,
          MaterialPageRoute(
            builder: (context) => const OnBoardingView(),
          ),
              (route) => false);
      log("Unauthorized: ${response.body.toString()}");
    } else if (response.statusCode == 403) {
       await sp?.removeUserInfo();
      Navigator.pushAndRemoveUntil(
          navigator.currentContext!,
          MaterialPageRoute(
            builder: (context) => const OnBoardingView(),
          ),
              (route) => false);
      log("Forbidden: ${response.body.toString()}");
    } else if (response.statusCode == 404) {

      log("Not Found: ${response.body.toString()}");
    } else if (response.statusCode == 500) {
      log("Unhandled Status Code: ${response.body.toString()}");
    }
    
    
    return response;
  }

  Future<http.Response?> callGetApi({
    required String url,
  }) async {
    http.Response? response;
    Map<String,String> headers = <String, String>{
      'Content-Type': 'application/json',
      'device_type': 'mobile',
      "locale": "${sp?.getString(LocalConfig.languageCode)}",
      'Authorization': "Bearer ${sp?.getString(LocalConfig.token) ?? " "}",
    };
    try {
      final isInternet = await checkInternet();

      if (!isInternet) {
      var result = await showDialog(
            barrierDismissible: false,
            context: navigator.currentContext!,
            builder: (context) => PopUp(
                onTap: () {
                  Navigator.pop(context);
                },
                message: AppLocalizations.of(context)?.check_your_internet_connection_and_try_again??'Check your internet connection and try again !',
                popupType: PopupType.noInternet));
        return result;
      }
      response = await http.get(
        Uri.parse(url),
        headers: headers
      );
      log('URL >>>>>>>>>>>>>>>>>>>>>>>>>>>> $url');
      log("header Get Api  >>>>>>>>>>>>>>>>>> $headers");
      log('Token >>>>>>>>>>>>>>>>>>>>>>>>>>>> ${sp?.getString(LocalConfig.token) ?? " "}');
      log("Response Code >>>>>>>>>>>>>>>>>>>>>>>> ${response.statusCode}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        log("Response Body >>>>>>>>>>>>>>>>>>>>>>>> ${response.body.toString()}");
      } else if (response.statusCode == 400) {
        log("Bad Request: ${response.body.toString()}");
      } else if (response.statusCode == 401) {
           Navigator.pushAndRemoveUntil(
            navigator.currentContext!,
            MaterialPageRoute(
              builder: (context) => const OnBoardingView(),
            ),
                (route) => false);
        log("Unauthorized: ${response.body.toString()}");
      } else if (response.statusCode == 403) {
        await sp?.removeUserInfo();
        Navigator.pushAndRemoveUntil(
            navigator.currentContext!,
            MaterialPageRoute(
              builder: (context) => const OnBoardingView(),
            ),
                (route) => false);
        log("Forbidden: ${response.body.toString()}");
      } else if (response.statusCode == 404) {

        log("Not Found: ${response.body.toString()}");
      } else if (response.statusCode == 500) {
        showDialog(
            barrierDismissible: false,
            context: navigator.currentContext!,
            builder: (context) => PopUp(
                onTap: () {
                  Navigator.pop(context);
                },
                message: AppLocalizations.of(context)?.check_your_internet_connection_and_try_again??'Check your internet connection and try again !',
                popupType: PopupType.noInternet));
        log("Internal Server Error: ${response.body.toString()}");
      } else {
        log("Unhandled Status Code: ${response.body.toString()}");
      }
    } on SocketException catch (exception) {
      log("SocketException: $exception");
      rethrow;
    } catch (e) {
      log("Exception: $e");
    }

    return response;
  }

  Future<http.Response?> callFcmNotificationApi({
    required Map<String, dynamic> jsonData,
  }) async {
    http.Response? response;
    try {
      Map<String, String>? headers = {
        'Content-Type': 'application/json',
        "locale": "${sp?.getString(LocalConfig.languageCode)}",
        'Authorization': 'key=${ApiConfig.firebaseServerKey}'
      };
      response = await http.post(Uri.parse(ApiConfig.fcmUrl),
          headers: headers, body: jsonEncode(jsonData));
    } on SocketException {
      rethrow;
    } catch (e) {
      log(e.toString());
    }
    log('URL >>>>>>>>>>>>>>>>>>>>>>>>>>>> ${ApiConfig.fcmUrl}');
    log('BODY >>>>>>>>>>>>>>>>>>>>>>>>>>>> $jsonData');
    log('statusCode >>>>>>>>>>>>>>>>>>>>>>>>>>>> ${response!.statusCode}');
    log(response.body.toString());
    return response;
  }
}
