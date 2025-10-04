import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../Response Model/GuestUserDetailModel.dart';
import '../../Response Model/UserDetailsListModel.dart';
import '../../main.dart';

class PopOverProvider extends ChangeNotifier {
  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Listing Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  UserDetailListModel? userDetailListModel;
  List<Interests> interests = [];
  List<Language> language = [];
  List<String> media = [];

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Listing Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  GuestUserDetailModel? guestUserDetailModel;

  List<InterestsList> interestsList = [];
  List<LanguageList> languageList = [];
  List<String> mediaList = [];
  // context.read<MapController>().getLocation();

  Future<void> guestUserDetailsApi(String userId, lat, long) async {
    Map<String, dynamic> jsonData = {};
    // showLoader(navigator.currentContext!);
    await apiProvider
        .callGuestUserDetailApi(jsonData,
            userId: userId, latitude: lat, longitude: long)
        .then((response) {
      // Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        guestUserDetailModel = response;
        interestsList = response.data?.interests ?? [];
        languageList = response.data?.language ?? [];
        mediaList = response.data?.media ?? [];

        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> userDetailsApi(String userId) async {
    Map<String, dynamic> jsonData = {};
    EasyLoading.show();
    await apiProvider.callUserDetailsApi(jsonData, userId).then((response) {
      EasyLoading.dismiss();
      if (response.success == true) {
        userDetailListModel = response;
        interests = response.data?.interests ?? [];
        language = response.data?.language ?? [];
        // media = response.data?.media??[];

        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }
}
