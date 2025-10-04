import 'dart:developer';

import 'package:cherlish/main.dart';
import 'package:cherlish/widget/loader.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../Response Model/CMSModel/TermsConditionsModel.dart';
import '../Response Model/NotificationCountModel.dart';

class CSMProvider extends ChangeNotifier {
  TermsConditionsModel? termsConditionsModel;

  NotificationCountModel? notificationCountModel;

  Future<void> aboutUsAPi() async {
    Map<String, dynamic> jsonData = {};
    showLoader(navigator.currentContext!);
    await apiProvider.callAboutUsApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        termsConditionsModel = response;

        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> callNotificationCountApi() async {
    Map<String, dynamic> jsonData = {};
    EasyLoading.show();
    await apiProvider.callNotificationCount(jsonData).then((response) {
      EasyLoading.dismiss();
      if (response.success == true) {
        notificationCountModel = response;
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    }).onError((error, stackTrace) {
      EasyLoading.dismiss();
    });
  }

  Future<void> privacyPolicyAPi() async {
    Map<String, dynamic> jsonData = {};
    showLoader(navigator.currentContext!);
    await apiProvider.callPrivacyPolicyApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        termsConditionsModel = response;
        notifyListeners();
        //
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤  About Us Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<void> termsConditionsAPi() async {
    Map<String, dynamic> jsonData = {};
    showLoader(navigator.currentContext!);
    await apiProvider.callTermsConditionsApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        termsConditionsModel = response;
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }
}
