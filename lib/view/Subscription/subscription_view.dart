import 'dart:developer';

import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/Provider/registerProvider.dart';
import 'package:cherlish/Response%20Model/SubscriptionModel.dart';
import 'package:cherlish/Response%20Model/TransactionModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/view/Subscription/CheckoutView.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../main.dart';
import '../../utils/app_images.dart';
import '../../widget/bottom_nav.dart';
import 'CheckoutProvider/CheckoutProvider.dart';

class SubscriptionView extends StatefulWidget {
  String? comeTo;
  Data1? selectedSubscription;
  bool? showBack;

  SubscriptionView(
      {super.key,
      this.selectedSubscription,
      this.comeTo,
      this.showBack = true});

  @override
  State<SubscriptionView> createState() => _SubscriptionViewState();
}

class _SubscriptionViewState extends State<SubscriptionView> {
  int selected = 0;
  String? idSubscription;
  String? productId;
  String? month;
  int? prince;
  SubscriptionResponseModel? subscriptionResponseModel;
  List<Data1> data = [];
  TransactionModel? transactionModel;
  Data1? selectedSubscription;
  List<int> subscriptionPrices = [];

  List<String> subscriptionId = [];
  List<String> idProduct = [];
  TransactionModel? transactionModels;

  bool areSkipPlan() {
    return subscriptionId.isEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        child: Scaffold(
          backgroundColor: kBackground,
          body: RefreshIndicator(
            color: kRedDE,
            backgroundColor: kBackground,
            onRefresh: () async {
              await subscriptionApi().then((value) {
                setState(() {
                  log("Selected value $selected");
                  log("widget selectedSubscription Value ${widget.selectedSubscription != null}");
                  selectedSubscription =
                      subscriptionResponseModel?.data?.data?[selected];
                });
              });
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(
                    right: 24.0, top: 24.0, left: 24.0, bottom: 90.0),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        (widget.showBack ?? false)
                            ? GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Image.asset(
                                  kBackLogo,
                                  scale: 4,
                                ),
                              )
                            : const SizedBox(),
                        const Spacer(),
                        Column(
                          children: [
                            Text(
                              AppLocalizations.of(context)?.upgrade_plan_to ??
                                  "Upgrade Plan to",
                              style: kRegularTextStyle.copyWith(
                                  fontSize: 18, color: kRedDE),
                            ),
                            Text(
                              AppLocalizations.of(context)?.luxury_experience ??
                                  "Luxury Experience",
                              style: kBoldTextStyle.copyWith(
                                  fontSize: 18, color: kRedDE),
                            )
                          ],
                        ),
                        const Spacer(),
                        widget.comeTo == "Profile"
                            ? const SizedBox()
                            : InkWell(
                                onTap: () {
                                  transactionsCreateApi();
                                },
                                child: Text(
                                  AppLocalizations.of(context)?.skip ?? "Skip",
                                  style: kRegularTextStyle.copyWith(
                                      color: kBlue31,
                                      decoration: TextDecoration.underline,
                                      decorationColor: kBlue31),
                                ),
                              )
                      ],
                    ),
                    heightGap(10.0),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount:
                          subscriptionResponseModel?.data?.data?.length ?? 0,
                      itemBuilder: (context, index) {
                        var responseData =
                            subscriptionResponseModel?.data?.data?[index];
                        if (responseData != null) {
                          return Column(
                            children: [
                              Visibility(
                                visible: selected == index,
                                child: Container(
                                  padding: const EdgeInsets.all(12.0),
                                  margin: const EdgeInsets.only(top: 16.0),
                                  decoration: BoxDecoration(
                                    color: kRedDE,
                                    borderRadius: selected == index
                                        ? const BorderRadius.only(
                                            topLeft: Radius.circular(8.0),
                                            topRight: Radius.circular(8.0))
                                        : BorderRadius.zero,
                                    border: Border.all(
                                      color: kRedDE,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.thumb_up_off_alt_rounded,
                                        color: kPureWhite,
                                      ),
                                      widthGap(4.0),
                                      Text(
                                        AppLocalizations.of(context)
                                                ?.recommended ??
                                            "Recommended",
                                        style: kMediumTextStyle.copyWith(
                                            fontSize: 15.0, color: kPureWhite),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(12.0),
                                margin: const EdgeInsets.only(bottom: 16.0),
                                decoration: BoxDecoration(
                                  borderRadius: selected == index
                                      ? const BorderRadius.only(
                                          bottomLeft: Radius.circular(8.0),
                                          bottomRight: Radius.circular(8.0))
                                      : BorderRadius.circular(8.0),
                                  border: Border.all(
                                    color: kGrayD9,
                                    width: 1.0,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          responseData.title ?? "",
                                          style: kRegularTextStyle.copyWith(
                                              color: kBlack12, fontSize: 14),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            log("${responseData.id}");
                                            selected = index;
                                            setState(() {
                                              selectedSubscription =
                                                  subscriptionResponseModel
                                                      ?.data?.data?[index];
                                            });
                                          },
                                          child: selected == index
                                              ? Image.asset(
                                                  kSelect,
                                                  scale: 3.5,
                                                )
                                              : Image.asset(
                                                  kUnselect,
                                                  scale: 3.5,
                                                ),
                                        )
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          "${responseData.currency} ${responseData.price.toStringAsFixed(2) ?? ""}/",
                                          style: kBoldTextStyle.copyWith(
                                              color: kBlack12, fontSize: 22),
                                        ),
                                        Text(
                                          responseData.validityIn ?? "",
                                          style: kRegularTextStyle.copyWith(
                                              color: kBlack12, fontSize: 14),
                                        ),
                                      ],
                                    ),
                                    const Divider(
                                      color: kGrayEE,
                                    ),
                                    Html(
                                      data: responseData.description ?? "",
                                      style: {
                                        "body": Style(
                                          fontSize: FontSize(12.0),
                                          color: kBlack12,
                                          fontFamily: "Sk-Modernist",
                                          fontWeight: FontWeight.w400,
                                        ),
                                      },
                                    )
                                  ],
                                ),
                              ),
                            ],
                          );
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          bottomSheet: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
            height: 86.0,
            decoration: const BoxDecoration(
              color: kPureWhite,
              boxShadow: [
                BoxShadow(
                  color: kGray68,
                  blurRadius: 0.5,
                )
              ],
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20.0),
                  topLeft: Radius.circular(20.0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)?.total ?? "Total",
                      style: kRegularTextStyle.copyWith(
                          color: kBlack12, fontSize: 13.0),
                    ),
                    Row(
                      children: [
                        Text(
                          "${selectedSubscription?.currency ?? ""} ${selectedSubscription?.price.toStringAsFixed(2) ?? ""}/",
                          style: kBoldTextStyle.copyWith(
                              color: kBlack12, fontSize: 22.0),
                        ),
                        Text(
                          selectedSubscription?.validityIn ?? "",
                          style: kRegularTextStyle.copyWith(
                              color: kBlack12, fontSize: 14.0),
                        ),
                      ],
                    ),
                  ],
                ),
                Button(
                    onTap: () {
                      if (selectedSubscription?.price == 0) {
                        transactionsCreateApi().then((value) {
                          context.read<RegisterProvider>().clearData();
                        });
                      } else {
                        context
                            .read<CheckoutProvider>()
                            .subscriptionsDetailApi(
                                selectedSubscription?.id ?? "")
                            .then((value) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CheckoutView(
                                whereComeTo: widget.comeTo ?? "",
                                subscriptionId: selectedSubscription?.id ?? "",
                              ),
                            ),
                          );
                        });
                      }
                    },
                    buttonText: AppLocalizations.of(context)?.subscribe_now ??
                        "Subscribe Now")
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 0), () async {
      await subscriptionApi().then((value) {
        setState(() {
          log("fsdfsfs$selected");
          log("fsdfsfs${widget.selectedSubscription != null}");
          selectedSubscription =
              subscriptionResponseModel?.data?.data?[selected];
        });
      });
    });
    super.initState();
  }

  Future<void> subscriptionApi() async {
    Map<String, dynamic> jsonData = {};
    EasyLoading.show();
    await apiProvider.callSubscriptionApi(jsonData).then((response) {
      EasyLoading.dismiss();
      if (response.success == true) {
        setState(() {
          subscriptionResponseModel = response;
        });
      } else {}
    }).onError((error, stackTrace) {
      EasyLoading.dismiss();
    });
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 4. Transactions Create Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<void> transactionsCreateApi() async {
    Map<String, dynamic> jsonData = {
      "subscription": selectedSubscription?.id,
      "paymentId": "1234567890",
      "paymentType": "Card",
      "subscription_name": selectedSubscription?.title ?? "",
      "user": sp?.getString(LocalConfig.userId),
    };
    EasyLoading.show();
    await apiProvider.callTransactionsCreateApi(jsonData).then((response) {
      EasyLoading.dismiss();
      if (response.success == true) {
        transactionModels = response;
        Navigator.pushAndRemoveUntil(
            navigator.currentContext!,
            MaterialPageRoute(builder: (context) => const BottomBarScreen()),
            (route) => false);

        // Fluttertoast.showToast(msg:response.message??"");
      } else {
        Fluttertoast.showToast(msg: response.message ?? "");
      }
    }).onError((error, stackTrace) {
      EasyLoading.dismiss();
    });
  }
}
