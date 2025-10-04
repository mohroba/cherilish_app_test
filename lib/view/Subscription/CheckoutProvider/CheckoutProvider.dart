import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/main.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../Response Model/ApplyCouponModel.dart';
import '../../../Response Model/CreatePaymentModel.dart';
import '../../../Response Model/SubscriptionsDetailModel.dart';
import '../../../widget/loader.dart';
import '../web_view.dart';

class CheckoutProvider extends ChangeNotifier {
  final couponController = TextEditingController();

  SubscriptionsDetailModel? subscriptionsDetailModel;

  ApplyCouponModel? applyCouponModel;
  CreatePaymentModel? createPaymentModel;

  Future<void> applyCouponApi(
      {required String couponCode,
      required String subscriptionId,
      required var amount}) async {
    if (couponController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_coupon_code ??
              "Please Enter Coupon Code");
    } else {
      Map<String, dynamic> jsonData = {
        "coupon": couponCode,
        "subscription": subscriptionId,
        "amount": amount
      };
      showLoader(navigator.currentContext!);
      await apiProvider.callApplyCouponApi(jsonData).then((response) {
        Navigator.pop(navigator.currentContext!);
        if (response.success == true) {
          applyCouponModel = response;
          notifyListeners();
        } else {
          Fluttertoast.showToast(
              msg: AppLocalizations.of(navigator.currentContext!)
                      ?.invalid_coupon_code ??
                  "Invalid Coupon Code.");
        }
      });
    }
  }

  Future<void> createSubscriptionApi(
      {required String price,
      required String totalPrice,
      required var discountPrice,
      required String subscriptionId,
      required String productId,
      required String subscriptionName,
      required String couponCode,
      required String currency,
      String? comeTo}) async {
    Map<String, dynamic> jsonData = {
      "amount": price,
      "totalAmount": totalPrice,
      "discountAmount": discountPrice,
      "subscriptionId": subscriptionId,
      "productId": productId,
      "subscription_name": subscriptionName,
      "user": sp?.getString(LocalConfig.userId),
      "coupon": couponCode,
      "currency": currency,
    };
    showLoader(navigator.currentContext!);
    await apiProvider.createPaymentApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        createPaymentModel = response;
        applyCouponModel = null;
        couponController.clear();
        notifyListeners();
        Navigator.push(
          navigator.currentContext!,
          MaterialPageRoute(
            builder: (context) => WebviewScreen(
              accountLink: response.data?.url ?? "",
              whereComeTo: comeTo,
            ),
          ),
        );
      } else {
        Fluttertoast.showToast(msg: response.message ?? "");
      }
    });
  }

  @override
  void dispose() {
    couponController.dispose();
    super.dispose();
  }

  Future<void> subscriptionsDetailApi(String id) async {
    Map<String, dynamic> jsonData = {};
    showLoader(navigator.currentContext!);
    await apiProvider
        .callSubscriptionsDetailApi(jsonData, subscriptionsId: id)
        .then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        subscriptionsDetailModel = response;
        applyCouponModel = null;
        notifyListeners();
      } else {
        Fluttertoast.showToast(msg: response.message ?? "");
      }
    });
  }
}
