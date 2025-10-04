/*import 'package:cherlish/Response%20Model/DeleteAccountModel.dart';
import 'package:cherlish/view/Auth/login_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';

import '../../main.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/text_style.dart';
import '../../widget/loader.dart';
import '../../widget/logoutPopUp.dart';
import 'package:cherlish/l10n/app_localizations.dart';

class DeleteAccountView extends StatefulWidget {
  const DeleteAccountView({super.key});

  @override
  State<DeleteAccountView> createState() => _DeleteAccountViewState();
}

class _DeleteAccountViewState extends State<DeleteAccountView> {
  final reasonController = TextEditingController();
  bool isAlready = false;
  bool isFound = false;
  bool isUseful = false;
  bool isSafety = false;
  bool isDidNot = false;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 1. change Password Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  @override
  void dispose() {
    // TODO: implement dispose
    reasonController.clear();
    super.dispose();
  }

  DeleteAccountModel? deleteAccountModel;

  Future<void> deleteAccountApi() async {
    if (!isAlready && !isFound && !isUseful && !isSafety && !isDidNot) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(context)?.please_enter_your_reason ??
              "Please enter your reason!");
    } else {
      Map<String, dynamic> jsonData = {
        "removeReason": reasonController.text.trim()
      };
      showLoader(context);
      await apiProvider.callDeleteAccountApi(jsonData).then((response) {
        Navigator.pop(context);
        if (response.success == true) {
          deleteAccountModel = response;
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const LoginView()));

          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LoginView()),
              (route) => false);
        } else {}
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kRedDE,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(Icons.arrow_back)),
            widthGap(10.0),
            Text(
              AppLocalizations.of(context)?.delete_account ?? "Delete Account",
              style: kRegularTextStyle.copyWith(fontSize: 15),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)?.we_are_sorry_that_youre_leaving ??
                    "We are sorry that you’re leaving!",
                style: kRegularTextStyle.copyWith(fontSize: 16.0),
              ),
              heightGap(16.0),
              Text(
                AppLocalizations.of(context)?.before_you_disable ??
                    "Before you disable your account, can you tell us why you’re leaving?",
                style: kRegularTextStyle.copyWith(fontSize: 12.0),
              ),
              heightGap(12.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 20.0,
                    height: 20.0,
                    child: Checkbox(
                        side: const BorderSide(color: kGray68),
                        activeColor: kRedDE,
                        value: isAlready,
                        onChanged: (value) {
                          isAlready = value!;

                          setState(() {});
                        }),
                  ),
                  const SizedBox(
                    width: 10.0,
                  ),
                  FittedBox(
                    child: Text(
                      AppLocalizations.of(context)?.already_have ??
                          'Already have partner',
                      style: kRegularTextStyle.copyWith(
                        fontSize: 14.0,
                        color: kBlack12,
                      ),
                    ),
                  ),
                ],
              ),
              heightGap(12.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 20.0,
                    height: 20.0,
                    child: Checkbox(
                        side: const BorderSide(color: kGray68),
                        activeColor: kRedDE,
                        value: isFound,
                        onChanged: (value) {
                          isFound = value!;

                          setState(() {});
                        }),
                  ),
                  const SizedBox(
                    width: 10.0,
                  ),
                  FittedBox(
                    child: Text(
                      AppLocalizations.of(context)?.found_partner ??
                          'Found partner',
                      style: kRegularTextStyle.copyWith(
                        fontSize: 14.0,
                        color: kBlack12,
                      ),
                    ),
                  ),
                ],
              ),
              heightGap(12.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 20.0,
                    height: 20.0,
                    child: Checkbox(
                        side: const BorderSide(color: kGray68),
                        activeColor: kRedDE,
                        value: isUseful,
                        onChanged: (value) {
                          isUseful = value!;

                          setState(() {});
                        }),
                  ),
                  const SizedBox(
                    width: 10.0,
                  ),
                  FittedBox(
                    child: Text(
                      AppLocalizations.of(context)?.i_dont_find ??
                          'I don’t find it useful',
                      style: kRegularTextStyle.copyWith(
                        fontSize: 14.0,
                        color: kBlack12,
                      ),
                    ),
                  ),
                ],
              ),
              heightGap(12.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 20.0,
                    height: 20.0,
                    child: Checkbox(
                        side: const BorderSide(color: kGray68),
                        activeColor: kRedDE,
                        value: isSafety,
                        onChanged: (value) {
                          isSafety = value!;

                          setState(() {});
                        }),
                  ),
                  const SizedBox(
                    width: 10.0,
                  ),
                  FittedBox(
                    child: Text(
                      AppLocalizations.of(context)
                              ?.i_have_safety_concernst_find ??
                          'I have safety concerns',
                      style: kRegularTextStyle.copyWith(
                        fontSize: 14.0,
                        color: kBlack12,
                      ),
                    ),
                  ),
                ],
              ),
              heightGap(12.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 20.0,
                    height: 20.0,
                    child: Checkbox(
                        side: const BorderSide(color: kGray68),
                        activeColor: kRedDE,
                        value: isDidNot,
                        onChanged: (value) {
                          isDidNot = value!;
                          setState(() {});
                        }),
                  ),
                  const SizedBox(
                    width: 10.0,
                  ),
                  FittedBox(
                    child: Text(
                      AppLocalizations.of(context)?.did_not_like_the_app ??
                          'Did not like the App',
                      style: kRegularTextStyle.copyWith(
                        fontSize: 14.0,
                        color: kBlack12,
                      ),
                    ),
                  ),
                ],
              ),
              Visibility(
                visible:
                    !(isAlready || isFound || isUseful || isSafety || isDidNot),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heightGap(20.0),
                    Text(
                        AppLocalizations.of(context)
                                ?.please_list_any_other_reasons ??
                            'Please list any other reasons',
                        style: kRegularTextStyle.copyWith(
                          fontSize: 14.0,
                          color: kBlack12,
                        )),
                    heightGap(4.0),
                    Container(
                      // height: 48.0,
                      padding: const EdgeInsets.all(5.0),
                      decoration: BoxDecoration(
                        color: kPureWhite,
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(
                          color: kGrayD9,
                          width: 1.0,
                        ),
                      ),
                      child: TextField(
                        maxLines: 5,
                        controller: reasonController,
                        decoration: InputDecoration(
                          hintText: AppLocalizations.of(context)?.enter ??
                              "Enter....",
                          focusColor: kGrayD9,
                          hintStyle: kRegularTextStyle.copyWith(
                            fontSize: 14.0,
                            color: kGray68,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 10.0, horizontal: 10),
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              heightGap(30.0),
              Button(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return LogoutDialog(
                            titleWidget:
                                Image.asset(kLogout, width: 70, height: 70),
                            message:
                                "Are you Sure do you want to Delete this account ?",
                            messageStyle: kRegularTextStyle.copyWith(
                                color: kBlack12, fontSize: 16),
                            onTap: () async {
                              await deleteAccountApi();
                            },
                          );
                        });
                  },
                  buttonText: AppLocalizations.of(context)?.delete_account ??
                      "Delete Account")
            ],
          ),
        ),
      ),
    );
  }
}*/

import 'package:cherlish/Response%20Model/DeleteAccountModel.dart';
import 'package:cherlish/view/Auth/login_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../main.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/text_style.dart';
import '../../widget/logoutPopUp.dart';

class DeleteAccountView extends StatefulWidget {
  const DeleteAccountView({super.key});

  @override
  State<DeleteAccountView> createState() => _DeleteAccountViewState();
}

class _DeleteAccountViewState extends State<DeleteAccountView> {
  final reasonController = TextEditingController();
  int? selectedReason;

  DeleteAccountModel? deleteAccountModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kRedDE,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(Icons.arrow_back),
            ),
            widthGap(10.0),
            Text(
              AppLocalizations.of(context)?.delete_account ?? "Delete Account",
              style: kRegularTextStyle.copyWith(fontSize: 15),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)?.we_are_sorry_that_youre_leaving ??
                    "We are sorry that you’re leaving!",
                style: kRegularTextStyle.copyWith(fontSize: 16.0),
              ),
              heightGap(16.0),
              Text(
                AppLocalizations.of(context)?.before_you_disable ??
                    "Before you disable your account, can you tell us why you’re leaving?",
                style: kRegularTextStyle.copyWith(fontSize: 12.0),
              ),
              heightGap(12.0),
              buildReasonOption(
                AppLocalizations.of(context)?.already_have ??
                    'Already have partner',
                1,
              ),
              heightGap(12.0),
              buildReasonOption(
                AppLocalizations.of(context)?.found_partner ?? 'Found partner',
                2,
              ),
              heightGap(12.0),
              buildReasonOption(
                AppLocalizations.of(context)?.i_dont_find ??
                    'I don’t find it useful',
                3,
              ),
              heightGap(12.0),
              buildReasonOption(
                AppLocalizations.of(context)?.i_have_safety_concernst_find ??
                    'I have safety concerns',
                4,
              ),
              heightGap(12.0),
              buildReasonOption(
                AppLocalizations.of(context)?.did_not_like_the_app ??
                    'Did not like the App',
                5,
              ),
              Visibility(
                visible: selectedReason == null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heightGap(20.0),
                    Text(
                      AppLocalizations.of(context)
                              ?.please_list_any_other_reasons ??
                          'Please list any other reasons',
                      style: kRegularTextStyle.copyWith(
                        fontSize: 14.0,
                        color: kBlack12,
                      ),
                    ),
                    heightGap(4.0),
                    Container(
                      padding: const EdgeInsets.all(5.0),
                      decoration: BoxDecoration(
                        color: kPureWhite,
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(
                          color: kGrayD9,
                          width: 1.0,
                        ),
                      ),
                      child: TextField(
                        maxLines: 5,
                        controller: reasonController,
                        decoration: InputDecoration(
                          hintText: AppLocalizations.of(context)?.enter ??
                              "Enter....",
                          focusColor: kGrayD9,
                          hintStyle: kRegularTextStyle.copyWith(
                            fontSize: 14.0,
                            color: kGray68,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 10.0, horizontal: 10),
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              heightGap(30.0),
              Button(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return LogoutDialog(
                            titleWidget:
                                Image.asset(kLogout, width: 70, height: 70),
                            message: AppLocalizations.of(context)
                                    ?.are_you_sure_you_want_to_delete_this_account ??
                                "Are you Sure do you want to Delete this account ?",
                            messageStyle: kRegularTextStyle.copyWith(
                                color: kBlack12, fontSize: 16),
                            onTap: () async {
                              await deleteAccountApi();
                            },
                          );
                        });
                  },
                  buttonText: AppLocalizations.of(context)?.delete_account ??
                      "Delete Account")
            ],
          ),
        ),
      ),
    );
  }

  Widget buildReasonOption(String label, int? value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: 20.0,
          height: 20.0,
          child: Radio(
            activeColor: kRedDE,
            value: value,
            groupValue: selectedReason,
            onChanged: (newValue) {
              setState(() {
                selectedReason = (selectedReason == value) ? null : value;
              });
            },
          ),
        ),
        widthGap(15.0),
        FittedBox(
          child: Text(
            label,
            style: kRegularTextStyle.copyWith(
              fontSize: 14.0,
              color: kBlack12,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> deleteAccountApi() async {
    if (selectedReason == null && reasonController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(context)?.please_enter_your_reason ??
              "Please enter your reason!");
    } else {
      Map<String, dynamic> jsonData = {
        "removeReason": reasonController.text.trim()
      };
      EasyLoading.show();
      await apiProvider.callDeleteAccountApi(jsonData).then((response) {
        EasyLoading.dismiss();
        if (response.success == true) {
          deleteAccountModel = response;
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LoginView()),
              (route) => false);
        } else {
          // Handle other cases
        }
      }).onError((error, stackTrace) {
        EasyLoading.dismiss();
      });
    }
  }

  @override
  void dispose() {
    reasonController.dispose();
    super.dispose();
  }
}
