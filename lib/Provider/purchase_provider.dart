import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:cherlish/Netowork%20Service/api_services.dart';
import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/model/product_model;.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:in_app_purchase/in_app_purchase.dart';
import 'dart:developer' as logger;



String goldSubscitpion = "Gold_Subscription";
String platinum = "platinum_subscription";

class IAPConnection {
  static InAppPurchase? _instance;
  static set instance(InAppPurchase value) {
    _instance = value;
  }

  static InAppPurchase get instance {
    _instance ??= InAppPurchase.instance;
    return _instance!;
  }
}

class PurchaseProvider extends ChangeNotifier {
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  final iapConnection = IAPConnection.instance;
  StoreState storeState = StoreState.loading;
  List<PurchasableProduct> products = [];

  PurchaseProvider() {
    final purchaseUpdated = iapConnection.purchaseStream;
    _subscription = purchaseUpdated.listen(
      _onPurchaseUpdate,
      onDone: _updateStreamOnDone,
      onError: _updateStreamOnError,
    );
    loadPurchases();
  }

  void _updateStreamOnDone() {
    _subscription.cancel();
  }

  void _updateStreamOnError(dynamic error) {
    //Handle error here
  }

  Future<void> _onPurchaseUpdate(
      List<PurchaseDetails> purchaseDetailsList) async {
    for (var purchaseDetails in purchaseDetailsList) {
      await _handlePurchase(purchaseDetails);
    }
  }

  Future<void> loadPurchases() async {
    final available = await iapConnection.isAvailable();
    if (!available) {
      storeState = StoreState.notAvailable;
      notifyListeners();
      return;
    }
    print("available is $available");
    const ids = <String>{
      "Gold_Subscription",
      "platinum_subscription",
      // storeKeyUpgrade,
    };

    final response = await iapConnection.queryProductDetails(ids);
    print("response is ${response.error}");
    print("response is ${response.productDetails}");
    for (var element in response.notFoundIDs) {
      debugPrint('Purchase $element not found');
    }

    products =
        response.productDetails.map((e) => PurchasableProduct(e)).toList();
    storeState = StoreState.available;
    notifyListeners();
  }

  Future<void> buy(PurchasableProduct product) async {
    final purchaseParam = PurchaseParam(productDetails: product.productDetails);
    switch (product.id) {
      case "Gold_Subscription":
        await iapConnection.buyNonConsumable(purchaseParam: purchaseParam);
        break;

      case "platinum_subscription":
        await iapConnection.buyNonConsumable(purchaseParam: purchaseParam);
        break;
      default:
        throw ArgumentError.value(
            product.productDetails, '${product.id} is not a known product');
    }
  }

  Future<void> _handlePurchase(PurchaseDetails purchaseDetails) async {
    if (purchaseDetails.status == PurchaseStatus.purchased) {
       log("verificatiin id ${purchaseDetails.verificationData.serverVerificationData}");
       print("verificatiin id ${purchaseDetails.verificationData.serverVerificationData}");
      logger.log("message ${purchaseDetails.verificationData.serverVerificationData}}");
  Fluttertoast.showToast(msg:purchaseDetails.verificationData.serverVerificationData);
      switch (purchaseDetails.productID) {
        case "Gold_Subscription":
       
          break;
        case "platinum_subscription":
          break;
      }
      verifyPurchase(purchaseDetails.verificationData.serverVerificationData);
    }

    if (purchaseDetails.pendingCompletePurchase) {
      await iapConnection.completePurchase(purchaseDetails);
    }
  }

  Future<void> verifyPurchase(String token) async {
    EasyLoading.show();
    http.Response? response = await ApiServices().callPostApi(
        url: ApiConfig.validateReceipt, jsonData: {"receipt": token});

    var decodedData = jsonDecode(response!.body);
    bool success = decodedData['success'];
    await EasyLoading.dismiss();
    if (success) {
      EasyLoading.showSuccess("Purchased");
    }
    print("decodedData is >>. $decodedData");
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
