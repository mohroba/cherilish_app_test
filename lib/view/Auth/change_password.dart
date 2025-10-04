import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/Response%20Model/ChangePasswordModel.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../main.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/loader.dart';
import '../../widget/outline_input_filed.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  bool isCurrent = true;
  bool isPassword = true;
  bool isRePassword = true;
  final currentController = TextEditingController();
  final passwordController = TextEditingController();
  final rePasswordController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    currentController.clear();
    passwordController.clear();
    rePasswordController.clear();

    super.dispose();
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 1. change Password Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  ChangePasswordModel? changePasswordModel;

  Future<void> changePasswordApi() async {
    if (currentController.text.isEmpty) {
      Fluttertoast.showToast(msg: 'Please Enter Current Password.');
    } else if (passwordController.text.isEmpty) {
      Fluttertoast.showToast(msg: 'Please Enter Password.');
    } else if (rePasswordController.text.isEmpty) {
      Fluttertoast.showToast(msg: 'Please Enter Re-Password.');
    } else if (rePasswordController.text != passwordController.text) {
      Fluttertoast.showToast(
          msg: 'Password and Re-enter Password should be different.');
    } else if (currentController.text == passwordController.text) {
      Fluttertoast.showToast(
          msg: 'New password should be different from the current password.');
    } else if (passwordController.text.length < 8) {
      Fluttertoast.showToast(msg: 'Password should be at least 8 characters long.');
    } else {
      Map<String, dynamic> jsonData = {
        "old_password": currentController.text.trim(),
        "new_password": passwordController.text.trim()
      };
      showLoader(context);
      await apiProvider.callChangePasswordApi(jsonData).then((response) {
        Navigator.pop(context);
        if (response.success == true) {
          changePasswordModel = response;
          // setState(() {
          //   sp?.putString(LocalConfig.token, response.data.token ?? "");
          //   sp?.putBool(LocalConfig.isLogin, true);
          // });
          Fluttertoast.showToast(msg: response.message??"");
          
          Navigator.pop(context);
        } else {
          Fluttertoast.showToast(msg: response.message??"");
          
        }
      });
    }
    return;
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
                onTap: (){
                  Navigator.pop(context);
                },
                child: const Icon(Icons.arrow_back)),
            widthGap(10.0),
            Text(
              AppLocalizations.of(context)?.change_password??"Change Password",
              style: kRegularTextStyle.copyWith(fontSize: 15),
            ),
          ],
        ),

      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)?.current_password??'Current Password',
                style: kRegularTextStyle.copyWith(fontSize: 13),
              ),
              kHeightGap(4.0),
              OutlineInputField(
                controller: currentController,
                hintText: AppLocalizations.of(context)?.current_password??"Current Password",
                obscureText: isCurrent,
                suffix: IconButton(
                  icon: isCurrent
                      ? const Icon(Icons.visibility_off_outlined, color: kGray68)
                      : const Icon(Icons.remove_red_eye_outlined, color: kGray68),
                  onPressed: () {
                    setState(() {
                      isCurrent = !isCurrent;
                    });
                  },
                ),
              ),
              kHeightGap(20.0),
              Text(
                AppLocalizations.of(context)?.password??'Password',
                style: kRegularTextStyle.copyWith(fontSize: 13),
              ),
              kHeightGap(4.0),
              OutlineInputField(
                controller: passwordController,
                hintText: AppLocalizations.of(context)?.password??"Password",
                obscureText: isPassword,
                suffix: IconButton(
                  icon: isPassword
                      ? const Icon(Icons.visibility_off_outlined, color: kGray68)
                      : const Icon(Icons.remove_red_eye_outlined, color: kGray68),
                  onPressed: () {
                    setState(() {
                      isPassword = !isPassword;
                    });
                  },
                ),
              ),
              kHeightGap(20.0),
              Text(
                AppLocalizations.of(context)?.reenter_password??'Re-enter Password',
                style: kRegularTextStyle.copyWith(fontSize: 13),
              ),
              kHeightGap(4.0),
              OutlineInputField(
                controller: rePasswordController,
                hintText: AppLocalizations.of(context)?.reenter_password??"Re-enter Password",
                obscureText: isRePassword,
                suffix: IconButton(
                  icon: isRePassword
                      ? const Icon(Icons.visibility_off_outlined, color: kGray68)
                      : const Icon(Icons.remove_red_eye_outlined, color: kGray68),
                  onPressed: () {
                    setState(() {
                      isRePassword = !isRePassword;
                    });
                  },
                ),
              ),
              heightGap(48.0),
              Button(onTap: () async {
                await changePasswordApi();
              }, buttonText:AppLocalizations.of(context)?.save?? "Save")
            ],
          ),
        ),
      ),
    );
  }
}
