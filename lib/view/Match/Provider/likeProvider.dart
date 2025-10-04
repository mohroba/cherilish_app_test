import 'dart:developer';

import 'package:cherlish/Response%20Model/BannerModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../../Response Model/LikeListModel.dart';
import '../../../Response Model/LikedUserDetailsModel.dart';
import '../../../Response Model/UnLikeUserModel.dart';
import '../../../main.dart';
import '../../../widget/loader.dart';

class LikeProvider extends ChangeNotifier {
  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Like List Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤
  int page = 1;
  LikeListModel? likeListModel;
  List<Docs> docs = [];
  bool isLoading = false;
  Future<void> likeListingApi(context) async {
    Map<String, dynamic> jsonData = {};
    isLoading = true;
    notifyListeners();
    await apiProvider
        .callLikeListApi(jsonData, currentPage: page)
        .then((response) {
      if (response.success == true) {
        isLoading = false;
        notifyListeners();
        likeListModel = response;

        if (page == 1) {
          docs.clear();
        }
        docs.addAll(response.data!.docs!);
        notifyListeners();
      } else {
        isLoading = false;
        notifyListeners();
        log('Something Went Wrong...');
      }
    });
  }

//  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Listing Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  UnLikeUserModel? unLikeUserModel;

  set setNewDocs(Docs docs) {
    this.docs.add(docs);
    log("docs--------->$docs");
    notifyListeners();
  }

  Future<void> unLikeUserAPi(String unLikeID, context) async {
    Map<String, dynamic> jsonData = {};
    showLoader(context);
    await apiProvider.callUserUnLikeApi(jsonData, unLikeID).then((response) {
      Navigator.pop(context);
      if (response.success == true) {
        unLikeUserModel = response;
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Listing Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  LikeUserDetailModel? likeUserDetailModel;
  List<Interests> interests = [];
  List<Language> language = [];
  List<String>? media = [];

  Future<void> callLikeUserDetail(String userId, context) async {
    Map<String, dynamic> jsonData = {};
    EasyLoading.show();
    await apiProvider.callLikeUserDetailsApi(jsonData, userId).then((response) {
     EasyLoading.dismiss();
      if (response.success == true) {
        likeUserDetailModel = response;
        interests = response.data?.interests ?? [];
        language = response.data?.language ?? [];
        media = response.data?.media ?? [];
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Banner Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  BannerModel? bannerModel;

  List<BannerData> bannerData = [];

  Future<void> callBanner() async {
    Map<String, dynamic> jsonData = {};
    // showLoader(navigator.currentContext!);
    await apiProvider.callBannerApi(jsonData).then((response) {
      // Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        bannerModel = response;
        bannerData = response.data?.data ?? [];
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }
}
