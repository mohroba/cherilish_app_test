import 'package:cherlish/Response%20Model/SetPasswordModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/view/Auth/register_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../main.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/helper.dart';
import '../../widget/outline_input_filed.dart';
import '../../widget/progress_bar.dart';

bool containsSpecialCharacter(String value) {
  RegExp regex = RegExp(r'^[a-zA-Z0-9_\-=@,\.;]+$');
  return regex.hasMatch(value);
}

class SetPasswordView extends StatefulWidget {
  const SetPasswordView({super.key});

  @override
  State<SetPasswordView> createState() => _SetPasswordViewState();
}

class _SetPasswordViewState extends State<SetPasswordView> {
  bool isHide = true;
  bool isHide1 = true;
  final passwordController = TextEditingController();
  final rePasswordController = TextEditingController();

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 1. SignUp Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  SetPasswordModel? setPasswordData;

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  const Spacer(),
                  Image.asset(
                    kAppRedLogo,
                    scale: 6,
                  ),
                  const Spacer(),
                ],
              ),
              RichText(
                text: TextSpan(
                    text: "3",
                    style:
                        kRegularTextStyle.copyWith(color: kRedDE, fontSize: 20),
                    children: [
                      TextSpan(
                          text: "/7",
                          style: kRegularTextStyle.copyWith(
                              color: kBlack12, fontSize: 20))
                    ]),
              ),
              kHeightGap(16.0),
              progressBar(0.0),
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
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter(passwordPattern, allow: false)
                ],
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
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter(passwordPattern, allow: false)
                ],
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
              kHeightGap(20.0),
              Button(
                  onTap: () async {
                    await setPassword();
                  },
                  buttonText: AppLocalizations.of(context)?.next ?? "Next")
            ],
          ),
        ),
      ),
    ));
  }

  @override
  void dispose() {
    // TODO: implement dispose
    passwordController.dispose();
    rePasswordController.dispose();
    super.dispose();
  }

  Future<void> setPassword() async {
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
              'Password and Re-enter Password should be the same.');
    } else if (passwordController.text.length < 8) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(context)
                  ?.password_should_be_at_8_characters_long ??
              'Password should be at least 8 characters long.');
    } else {
      Map<String, dynamic> jsonData = {
        "password": passwordController.text,
      };
      EasyLoading.show();
      await apiProvider.callSetPasswordApi(jsonData).then((response) {
        EasyLoading.dismiss();

        if (response.success == true) {
          setPasswordData = response;

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const RegisterView(),
            ),
          );
        } else if (response.success == false) {
          Fluttertoast.showToast(msg: response.message ?? "");
        }
      }).onError((error, stackTrace) {
        EasyLoading.dismiss();
      });
    }
    return;
  }
}
