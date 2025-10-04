import 'package:cherlish/widget/helper.dart';
import 'package:cherlish/widget/text_widget.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import 'CouponProvider.dart';
import 'TicketClipper.dart';

class CouponsView extends StatefulWidget {
  const CouponsView({super.key});

  @override
  State<CouponsView> createState() => _CouponsViewState();
}

class _CouponsViewState extends State<CouponsView> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Scaffold(
        appBar: AppBar(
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
                text: AppLocalizations.of(context)?.offers ?? "Offers",
                color: kPureWhite,
              ),
            ],
          ),
        ),
        body: Consumer<CouponProvider>(builder: (context, value, child) {
          return RefreshIndicator(
            color: kRedE9,
            backgroundColor: kBackground,
            onRefresh: () async {
              await context.read<CouponProvider>().couponList();
            },
            child: ListView.builder(
                padding: const EdgeInsets.all(10.0),
                itemCount: value.couponData.length ?? 0,
                itemBuilder: (context, index) {
                  var data = value.couponData[index];
                  return Container(
                    padding: const EdgeInsets.all(10.0),
                    child: PhysicalShape(
                      color: Colors.white,
                      elevation: 4,
                      shadowColor: const Color(0xFFE4E4E4).withOpacity(0.5),
                      clipper: TicketClipper(),
                      child: Stack(
                        children: <Widget>[
                          ClipPath(
                            clipper: TicketClipper(),
                            child: CustomPaint(
                              child: Container(
                                // height: 100,
                                width: MediaQuery.of(context).size.width,
                                color: kRedE9,
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextWidget(
                                        text: data.title ?? "",
                                        color: kPureWhite,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                    heightGap(5.0),
                                    TextWidget(
                                        text:
                                            "${AppLocalizations.of(context)?.valid_till ?? "Valid till"} : ${getDateFormatted(data.startDate ?? "")} ${AppLocalizations.of(context)?.to ?? "to"} ${getDateFormatted(data.endDate ?? "")}",
                                        color: kPureWhite,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                    heightGap(5.0),
                                    TextWidget(
                                      text:
                                          "${AppLocalizations.of(context)?.you_get ?? "You get"} : ${data.discount ?? ""} %",
                                      color: kPureWhite,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    heightGap(10.0),
                                    GestureDetector(
                                      onTap: () {
                                        if (data.code != null &&
                                            data.code!.isNotEmpty) {
                                          Clipboard.setData(ClipboardData(
                                              text: data.code ?? ""));
                                        }
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "${AppLocalizations.of(context)?.the_coupon_code_is_a_copy ?? "Coupon code is copy"} ${data.code ?? ""}",
                                            ),
                                            backgroundColor: kRedE9,
                                            duration:
                                                const Duration(seconds: 2),
                                          ),
                                        );
                                      },
                                      child: Visibility(
                                        visible: data.code != null &&
                                            data.code!.isNotEmpty,
                                        replacement: const SizedBox(),
                                        child: DottedBorder(
                                          padding: const EdgeInsets.all(10.0),
                                          color: kPureWhite,
                                          strokeWidth: 1,
                                          child: TextWidget(
                                            text:
                                                "${AppLocalizations.of(context)?.use_code ?? "Use Code"} : ${data.code ?? "N/A"}",
                                            color: kPureWhite,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                    heightGap(10.0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          );
        }),
      ),
    );
  }
}
