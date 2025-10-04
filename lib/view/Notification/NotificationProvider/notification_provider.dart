import 'dart:developer';

import 'package:cherlish/Response%20Model/AllNotificationDeleteModel.dart';
import 'package:cherlish/Response%20Model/NearByUserModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../Response Model/NotificationAllReadModel.dart';
import '../../../Response Model/NotificationListModel.dart';
import '../../../Response Model/OneNotificationReadModel.dart';
import '../../../main.dart';
import '../../../widget/loader.dart';

class NotificationProvider extends ChangeNotifier {
  NotificationListModel? notificationListModel;
  List<Docs> docs = [];
  bool isLoading = false;
  int currentPage = 1;
  int? totalPages;
  RefreshController refreshController = RefreshController();

  // Todo: Notification Read

  NotificationAllReadModel? notificationAllReadModel;

  // Todo: Notification Delete

  AllNotificationDeleteModel? allNotificationDeleteModel;

  // Todo: One Notification Read

  OneNotificationReadModel? oneNotificationReadModel;

// Todo: Near By Notification

  NearByUserModel? nearByUserModel;

  List<NearByData> nearByData = [];

  Future<void> notificationAllDelete() async {
    Map<String, dynamic> jsonData = {};
    showLoader(navigator.currentContext!);
    await apiProvider.callNotificationAllDelete(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        allNotificationDeleteModel = response;
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> notificationAllRead(context) async {
    Map<String, dynamic> jsonData = {};
    showLoader(context);
    await apiProvider.callNotificationAllRead(jsonData).then((response) {
      Navigator.pop(context);
      if (response.success == true) {
        notificationAllReadModel = response;
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> notificationList(context) async {
    Map<String, dynamic> jsonData = {};
    isLoading = true;
    // docs.clear();
    notifyListeners();
    await apiProvider
        .callNotificationList(jsonData, currentPage: currentPage)
        .then((response) {
      if (response.success == true) {
        isLoading = false;
        notifyListeners();
        notificationListModel = response;
        if (currentPage == 1) {
          docs.clear();
        }
        docs.addAll(response.data?.docs ?? []);
        notifyListeners();
      } else {
        isLoading = false;
        notifyListeners();
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> notificationNearBy({required String notificationId}) async {
    Map<String, dynamic> jsonData = {};
    await apiProvider.callNearByNotification(jsonData).then((response) {
      if (response.success == true) {
        nearByUserModel = response;
        nearByData = response.data?.docs ?? [];
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  // Todo: One Notification Delete

  Future<void> notificationOneDelete({required String notificationId}) async {
    Map<String, dynamic> jsonData = {};
    await apiProvider
        .callOneNotificationDelete(jsonData, id: notificationId)
        .then((response) {
      if (response.success == true) {
        oneNotificationReadModel = response;
        Fluttertoast.showToast(msg: response.message ?? "");
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> notificationOneRead({required String notificationId}) async {
    Map<String, dynamic> jsonData = {};
    await apiProvider
        .callOneNotificationRead(jsonData, id: notificationId)
        .then((response) {
      if (response.success == true) {
        oneNotificationReadModel = response;
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }
}
