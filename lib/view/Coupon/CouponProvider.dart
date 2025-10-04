import 'dart:developer';
import 'package:flutter/cupertino.dart';
import '../../Response Model/CouponsListModel.dart';
import '../../main.dart';
import '../../widget/loader.dart';

class CouponProvider extends ChangeNotifier{

  CouponsListModel? couponsListModel;
  List<CouponData> couponData = [];

  Future<void> couponList() async {
    Map<String, dynamic> jsonData = {};
    showLoader(navigator.currentContext!);
    await apiProvider.callCouponsListApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        couponsListModel = response;
        couponData = response.data?.data ?? [];
        notifyListeners();
      } else {

        log('Something Went Wrong...');
      }
    });
  }

}