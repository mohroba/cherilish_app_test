import 'dart:io';

import 'package:cherlish/Provider/purchase_provider.dart';
import 'package:cherlish/model/product_model;.dart';
import 'package:cherlish/view/Subscription/CheckoutProvider/CheckoutProvider.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/text_widget.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../widget/helper.dart';
import '../../widget/outline_input_filed.dart';
// Already exists

class CheckoutView extends StatefulWidget {
  String? subscriptionId;
  String whereComeTo;

  CheckoutView({super.key, this.subscriptionId, required this.whereComeTo});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  late PurchaseProvider purchaseProvider;
  /* @override
  void initState() {
    Future.delayed(Duration.zero, () {
      context
          .read<CheckoutProvider>()
          .subscriptionsDetailApi(widget.subscriptionId ?? "");
    });
    super.initState();
  }*/

  @override
  void initState() {
    purchaseProvider = context.read<PurchaseProvider>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Consumer<CheckoutProvider>(builder: (context, value, child) {
        return Scaffold(
          backgroundColor: kBackground,
          appBar: AppBar(
            elevation: 0,
            automaticallyImplyLeading: false,
            backgroundColor: kRedDE,
            title: Row(
              children: [
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back)),
                widthGap(15.0),
                TextWidget(
                  text: AppLocalizations.of(context)?.checkout ?? "Checkout",
                  color: kPureWhite,
                )
              ],
            ),
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              value.subscriptionsDetailApi(widget.subscriptionId ?? "");
            },
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      text: AppLocalizations.of(context)?.plan_summary ??
                          "Plan Summary",
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    heightGap(15.0),
                    Container(
                      padding: const EdgeInsets.all(10.0),
                      decoration: BoxDecoration(
                          color: kPureWhite,
                          borderRadius: BorderRadius.circular(12.0),
                          boxShadow: const [
                            BoxShadow(
                                color: kGrayA7,
                                offset: Offset(0.5, 0.4),
                                blurRadius: 2.0)
                          ]),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget(
                                text: value.subscriptionsDetailModel?.data
                                        ?.title ??
                                    "Gold Plan",
                                fontSize: 22,
                                fontWeight: FontWeight.w400,
                              ),
                              Container(
                                  padding: const EdgeInsets.all(10.0),
                                  decoration: BoxDecoration(
                                      color: kRedE9,
                                      borderRadius:
                                          BorderRadius.circular(12.0)),
                                  child: Column(
                                    children: [
                                      TextWidget(
                                        color: kPureWhite,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        text:
                                            "${value.subscriptionsDetailModel?.data?.currency ?? ""} ${value.subscriptionsDetailModel?.data?.price.toStringAsFixed(2) ?? ""}",
                                      ),
                                      TextWidget(
                                        color: kPureWhite,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        text:
                                            "${value.subscriptionsDetailModel?.data?.validity ?? ""} ${value.subscriptionsDetailModel?.data?.validityIn ?? ""}",
                                      ),
                                    ],
                                  ))
                            ],
                          ),
                          TextWidget(
                              text: AppLocalizations.of(context)
                                      ?.your_plan_includes ??
                                  "Your plan includes"),
                          heightGap(15.0),
                          const Divider(),
                          Html(
                            data: value.subscriptionsDetailModel?.data
                                    ?.description ??
                                "",
                            style: {
                              "body": Style(
                                fontSize: FontSize(14.0),
                                color: kBlack12,
                                fontFamily: "Sk-Modernist",
                                fontWeight: FontWeight.w400,
                              ),
                            },
                          )
                        ],
                      ),
                    ),
                    heightGap(15.0),
                    TextWidget(
                      text: AppLocalizations.of(context)?.apply_coupon_code ??
                          "Apply Coupon Code",
                      fontSize: 22.0,
                      fontWeight: FontWeight.w400,
                    ),
                    heightGap(10.0),
                    OutlineInputField(
                      readOnly: value.applyCouponModel?.data?.isApplied != true
                          ? false
                          : true,
                      inputFormatters: [
                        UpperCaseFormatter(),
                      ],
                      suffix: TextButton(
                        onPressed: () {
                          if (value.applyCouponModel?.data?.isApplied != true) {
                            context.read<CheckoutProvider>().applyCouponApi(
                                couponCode: value.couponController.text.trim(),
                                amount: value
                                        .subscriptionsDetailModel?.data?.price
                                        .toStringAsFixed(2) ??
                                    "",
                                subscriptionId: widget.subscriptionId ?? "");
                          } else {
                            context
                                .read<CheckoutProvider>()
                                .subscriptionsDetailApi(
                                    widget.subscriptionId ?? "");
                            value.couponController.clear();
                          }
                        },
                        child: TextWidget(
                          text: value.applyCouponModel?.data?.isApplied != true
                              ? AppLocalizations.of(context)?.apply ?? "APPLY"
                              : AppLocalizations.of(context)?.remove ??
                                  "Remove",
                          color: value.applyCouponModel?.data?.isApplied != true
                              ? kGreen00
                              : kRedE9,
                          fontSize: 18,
                        ),
                      ),
                      hintText:
                          AppLocalizations.of(context)?.enter_coupon_code ??
                              "Enter Coupon Code".toUpperCase(),
                      controller: value.couponController,
                    ),
                    heightGap(15.0),
                    TextWidget(
                      text: AppLocalizations.of(context)?.payment_summary ??
                          "Payment Summary",
                      fontSize: 22.0,
                      fontWeight: FontWeight.w400,
                    ),
                    heightGap(20.0),
                    Container(
                      color: kPureWhite,
                      child: DottedBorder(
                        radius: const Radius.circular(12.0),
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                    text: AppLocalizations.of(context)
                                            ?.plan_price ??
                                        "Plan Price",
                                    fontSize: 18,
                                    fontWeight: FontWeight.w400),
                                TextWidget(
                                    text:
                                        "${value.subscriptionsDetailModel?.data?.currency ?? ""} ${value.subscriptionsDetailModel?.data?.price.toStringAsFixed(2) ?? ""}",
                                    fontSize: 18,
                                    fontWeight: FontWeight.w400)
                              ],
                            ),
                            heightGap(15.0),
                            value.applyCouponModel?.data?.discountAmount != null
                                ? Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextWidget(
                                          text: AppLocalizations.of(context)
                                                  ?.discount ??
                                              "Discount"),
                                      TextWidget(
                                        text:
                                            "- ${value.subscriptionsDetailModel?.data?.currency ?? ""} ${(value.applyCouponModel?.data?.discountAmount).toStringAsFixed(2) ?? ""}",
                                        fontSize: 18,
                                        fontWeight: FontWeight.w400,
                                        color: kGreen00,
                                      )
                                    ],
                                  )
                                : const SizedBox(),
                            value.applyCouponModel?.data?.discountAmount != null
                                ? heightGap(15.0)
                                : const SizedBox(),
                            const Divider(),
                            heightGap(20.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                    text: AppLocalizations.of(context)
                                            ?.total_price ??
                                        "Total Price",
                                    fontSize: 22,
                                    fontWeight: FontWeight.w600),
                                TextWidget(
                                    text: value.applyCouponModel?.data
                                                ?.finalAmount !=
                                            null
                                        ? "${value.subscriptionsDetailModel?.data?.currency ?? ""} ${value.applyCouponModel?.data?.finalAmount.toStringAsFixed(2) ?? ""}"
                                        : "${value.subscriptionsDetailModel?.data?.currency ?? ""} ${value.subscriptionsDetailModel?.data?.price.toStringAsFixed(2) ?? ""}",
                                    fontSize: 22,
                                    fontWeight: FontWeight.w600)
                              ],
                            ),
                            heightGap(15.0),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Button(
                onTap: () {
                  print("widget.subscriptionId ?? "
                      " is ${widget.subscriptionId ?? ""}");
                  print(
                      "product id ${value.subscriptionsDetailModel?.data?.slug}");

                  // context.read()<PurchasableProduct>.
                  if (Platform.isIOS) {
                    print("widget.subscriptionId ?? "
                        " is ${widget.subscriptionId ?? ""}");

                    if (purchaseProvider.products.isNotEmpty) {
                      PurchasableProduct? purchasableProduct;
                      if (value.subscriptionsDetailModel?.data?.slug ==
                          "gold-plan") {
                        purchasableProduct = purchaseProvider.products
                            .firstWhere((element) =>
                                element.productDetails.id == goldSubscitpion);
                      } else if (value.subscriptionsDetailModel?.data?.slug ==
                          "platinum-plan") {
                        purchasableProduct = purchaseProvider.products
                            .firstWhere((element) =>
                                element.productDetails.id == platinum);
                      }
                      if (purchasableProduct != null) {
                        purchaseProvider.buy(purchasableProduct);
                      }
                    } else {}

                    return;
                  }

                  // for android

                  context.read<CheckoutProvider>().createSubscriptionApi(
                        comeTo: widget.whereComeTo,
                        price:
                            value.applyCouponModel?.data?.actualAmount != null
                                ? (value.applyCouponModel?.data?.actualAmount
                                        .toString() ??
                                    "")
                                : (value.subscriptionsDetailModel?.data?.price
                                        .toStringAsFixed(2) ??
                                    ""),
                        totalPrice:
                            value.applyCouponModel?.data?.finalAmount != null
                                ? value.applyCouponModel?.data?.finalAmount
                                        .toStringAsFixed(2)
                                        .toString() ??
                                    ""
                                : value.subscriptionsDetailModel?.data?.price
                                        .toStringAsFixed(2)
                                        .toString() ??
                                    "",
                        discountPrice:
                            value.applyCouponModel?.data?.discountAmount != null
                                ? (value.applyCouponModel?.data?.discountAmount
                                    .toStringAsFixed(2))
                                : 0,
                        subscriptionId: widget.subscriptionId ?? "",
                        productId:
                            value.subscriptionsDetailModel?.data?.productId ??
                                "",
                        subscriptionName:
                            value.subscriptionsDetailModel?.data?.title ?? "",
                        couponCode: value.couponController.text,
                        currency:
                            value.subscriptionsDetailModel?.data?.currency ??
                                "",
                      );
                },
                buttonText: AppLocalizations.of(context)?.pay ?? "Pay"),
          ),
        );
      }),
    );
  }
}
