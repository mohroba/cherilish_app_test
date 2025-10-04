import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/app_images.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/view/Subscription/SubscriptionStaticModel.dart';
import 'package:cherlish/view/Subscription/thank_you_view.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';

import '../../Response Model/TransactionModel.dart';
import '../../main.dart';
import '../../widget/button.dart';
import '../../widget/helper.dart';
import '../../widget/loader.dart';

class PaymentView extends StatefulWidget {
  String paymentID;
  String amount;
  String? comeTo;

  PaymentView(
      {super.key, required this.amount, required this.paymentID, this.comeTo});

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  int currentIndex = 0;
  int upiSelect = 0;
  TransactionModel? transactionModel;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 4. Transactions Create Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<void> transactionsCreateApi() async {
    Map<String, dynamic> jsonData = {
      "subscription": widget.paymentID,
      "paymentId": "1234567890",
      "paymentType": "Card"
    };
    showLoader(context);
    await apiProvider.callTransactionsCreateApi(jsonData).then((response) {
      Navigator.pop(context);
      if (response.success == true) {
        transactionModel = response;
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ThankYouView(
                    comeTo: widget.comeTo,
                  )),
        );
      } else {}
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Scaffold(
        backgroundColor: kBackground,
        bottomSheet: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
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
                        "${AppLocalizations.of(context)?.sek ?? "SEK"} ${widget.amount ?? ""}",
                        style: kBoldTextStyle.copyWith(
                            color: kBlack12, fontSize: 22.0),
                      ),
                      Text(
                        AppLocalizations.of(context)?.month ?? "month",
                        style: kRegularTextStyle.copyWith(
                            color: kBlack12, fontSize: 14.0),
                      ),
                    ],
                  ),
                ],
              ),
              Button(
                  width: MediaQuery.of(context).size.width * .4,
                  onTap: () {
                    transactionsCreateApi();
                  },
                  buttonText:
                      AppLocalizations.of(context)?.pay_now ?? "Pay Now")
            ],
          ),
        ),
        appBar: AppBar(
          iconTheme: const IconThemeData(color: kPureWhite),
          backgroundColor: kRedDE,
          title: Text(
            AppLocalizations.of(context)?.payment_option ?? "Payment Option",
            style:
                kRegularTextStyle.copyWith(color: kPureWhite, fontSize: 15.0),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)?.credit_debit_cards ??
                    "Credit & Debit Cards",
                style:
                    kRegularTextStyle.copyWith(color: kBlack12, fontSize: 16.0),
              ),
              heightGap(8.0),
              Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                    color: kPureWhite,
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(color: kGrayA7, width: 1.0)),
                child: Column(
                  children: [
                    ListView.builder(
                        shrinkWrap: true,
                        itemCount: paymentModel.length,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          var paymentData = paymentModel[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: kPureWhite,
                                    borderRadius: BorderRadius.circular(8.0),
                                    border:
                                        Border.all(width: 1, color: kGrayA7)),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      paymentData.icon ?? "",
                                      scale: 4.0,
                                    ),
                                    Text(
                                      paymentData.card ??
                                          "Axis Bank  **** **** **** 6246",
                                      style: kRegularTextStyle.copyWith(
                                          color: kBlack12, fontSize: 14),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        currentIndex = index;
                                        setState(() {});
                                      },
                                      child: currentIndex == index
                                          ? Image.asset(
                                              kSelect,
                                              scale: 4,
                                            )
                                          : Image.asset(
                                              kUnselect,
                                              scale: 4,
                                            ),
                                    )
                                  ],
                                ),
                              ),
                              heightGap(12.0),
                            ],
                          );
                        }),
                    Row(
                      children: [
                        Image.asset(
                          kAdd,
                          scale: 4.0,
                        ),
                        widthGap(12.0),
                        Text(
                          "Add New Card",
                          style: kRegularTextStyle.copyWith(
                              fontSize: 14,
                              decoration: TextDecoration.underline),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              heightGap(24.0),
              Text(
                "UPI",
                style:
                    kRegularTextStyle.copyWith(color: kBlack12, fontSize: 16.0),
              ),
              heightGap(8.0),
              Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                    color: kPureWhite,
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(color: kGrayA7, width: 1.0)),
                child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: upiModel.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: kPureWhite,
                                borderRadius: BorderRadius.circular(8.0),
                                border: Border.all(width: 1, color: kGrayA7)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset(
                                  upiModel[index].icon ?? "",
                                  scale: 4.0,
                                ),
                                widthGap(10.0),
                                Text(
                                  upiModel[index].card ?? "Google Pay",
                                  style: kRegularTextStyle.copyWith(
                                      color: kBlack12, fontSize: 14),
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    upiSelect = index;
                                    setState(() {});
                                  },
                                  child: upiSelect == index
                                      ? Image.asset(
                                          kSelect,
                                          scale: 4,
                                        )
                                      : Image.asset(
                                          kUnselect,
                                          scale: 4,
                                        ),
                                )
                              ],
                            ),
                          ),
                          heightGap(8.0),
                        ],
                      );
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
