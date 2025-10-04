import 'package:cherlish/Response%20Model/ResetPasswordModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/view/Auth/login_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../main.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/loader.dart';
import '../../widget/outline_input_filed.dart';

class SetNewPasswordView extends StatefulWidget {
  String? mobile;
  String? dilCode;

  SetNewPasswordView({super.key, this.mobile, this.dilCode});

  @override
  State<SetNewPasswordView> createState() => _SetNewPasswordViewState();
}

class _SetNewPasswordViewState extends State<SetNewPasswordView> {
  bool isHide = true;
  bool isHide1 = true;
  final passwordController = TextEditingController();
  final rePasswordController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    passwordController.dispose();
    rePasswordController.dispose();
    super.dispose();
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 1. SignUp Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  ResetPasswordModel? resetPasswordModel;

  Future<void> resetPassword() async {
    if (passwordController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(context)?.please_enter_password ??
              'Please Enter Password.');
    } else if (rePasswordController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(context)?.please_enter_re_enter_password ??
              'Please Enter Re-enter Password.');
    } else if (rePasswordController.text != passwordController.text) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(context)
                  ?.password_and_re_enter_password_should_be_same ??
              'Password and Re-enter Password should be same.');
    } else {
      Map<String, dynamic> jsonData = {
        "password": passwordController.text,
        "mobileNumber": widget.mobile,
        "dialCode": widget.dilCode
      };
      showLoader(context);
      await apiProvider.callResetPasswordApi(jsonData).then((response) {
        Navigator.pop(context);

        if (response.success == true) {
          resetPasswordModel = response;
          // setState(() {
          //   sp?.putString(LocalConfig.token, response.data.token ?? "");
          //   sp?.putBool(LocalConfig.isLogin, true);
          // });

          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const LoginView(),
              ),
              (route) => false);
        } else {}
      });
    }
    return;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        child: Scaffold(
      backgroundColor: kBackground,
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset(
                  kBackLogo,
                  scale: 5,
                ),
              ),
              kHeightGap(20.0),
              Text(AppLocalizations.of(context)?.set_password ?? "Set Password",
                  style:
                      kRegularTextStyle.copyWith(fontSize: 24, color: kRedDE)),
              kHeightGap(20.0),
              Text(
                AppLocalizations.of(context)?.password ?? 'Password',
                style: kRegularTextStyle.copyWith(fontSize: 13),
              ),
              kHeightGap(4.0),
              OutlineInputField(
                controller: passwordController,
                hintText: AppLocalizations.of(context)?.password ?? "Password",
                obscureText: isHide,
                suffix: IconButton(
                  icon: isHide
                      ? const Icon(Icons.visibility_off_outlined,
                          color: kGray68)
                      : const Icon(Icons.remove_red_eye_outlined,
                          color: kGray68),
                  onPressed: () {
                    setState(() {
                      isHide = !isHide;
                    });
                  },
                ),
              ),
              kHeightGap(20.0),
              Text(
                AppLocalizations.of(context)?.reenter_password ??
                    'Re-enter Password',
                style: kRegularTextStyle.copyWith(fontSize: 13),
              ),
              kHeightGap(4.0),
              OutlineInputField(
                controller: rePasswordController,
                hintText: AppLocalizations.of(context)?.reenter_password ??
                    "Re-enter Password",
                obscureText: isHide1,
                suffix: IconButton(
                  icon: isHide1
                      ? const Icon(Icons.visibility_off_outlined,
                          color: kGray68)
                      : const Icon(Icons.remove_red_eye_outlined,
                          color: kGray68),
                  onPressed: () {
                    setState(() {
                      isHide1 = !isHide1;
                    });
                  },
                ),
              ),
              kHeightGap(80.0),
              Button(
                  onTap: () async {
                    /* Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const RegisterView()));*/
                    await resetPassword();
                  },
                  buttonText: AppLocalizations.of(context)?.save ?? "Save")
            ],
          ),
        ),
      ),
    ));
  }
}
