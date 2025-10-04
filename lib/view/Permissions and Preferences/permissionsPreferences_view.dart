import 'dart:developer';

import 'package:cherlish/widget/helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../Response Model/GetOwnProfileModel.dart';
import '../../Response Model/PermissionsModel.dart';
import '../../main.dart';
import '../../utils/app_colors.dart';
import '../../utils/text_style.dart';
import '../../widget/loader.dart';

class PermissionsPreferencesView extends StatefulWidget {
  const PermissionsPreferencesView({super.key});

  @override
  State<PermissionsPreferencesView> createState() =>
      _PermissionsPreferencesViewState();
}

class _PermissionsPreferencesViewState
    extends State<PermissionsPreferencesView> {
  PermissionsPreferencesModel? permissionsPreferencesModel;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Get User Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  GetOwnProfileModel? getOwnProfileModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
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
            widthGap(10.0),
            Text(
              AppLocalizations.of(context)?.permissions_and_preferences ??
                  "Permissions and Preferences",
              style: kRegularTextStyle.copyWith(fontSize: 15),
            ),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: const BoxDecoration(color: kPureWhite),
        child: Column(
          children: [
            ListTile(
              title: Text(
                AppLocalizations.of(context)?.hidden_album ?? "Hidden Album",
                style: kRegularTextStyle.copyWith(fontSize: 15),
              ),
              trailing: CupertinoSwitch(
                activeTrackColor: kRedDE,
                value: sp?.getBool(LocalConfig.switchHideAlbum) ?? false,
                onChanged: (value) async {
                  await callPermissionsPreferences(
                    isHideAlbum: value,
                    isHideAge: sp?.getBool(LocalConfig.switchHideAge),
                    isHideProfile: sp?.getBool(LocalConfig.switchHideProfile),
                    isShowLocation: sp?.getBool(LocalConfig.switchShowLocation),
                    isVideoCall: sp?.getBool(LocalConfig.switchVideoCall),
                  ).then((value) {
                    setState(() {});
                  });
                },
              ),
            ),
            const Divider(),
            ListTile(
              title: Text(
                AppLocalizations.of(context)?.hide_profile ?? "Hidden Profile",
                style: kRegularTextStyle.copyWith(fontSize: 15),
              ),
              trailing: CupertinoSwitch(
                activeTrackColor: kRedDE,
                value: sp?.getBool(LocalConfig.switchHideProfile) ?? false,
                onChanged: (value) async {
                  await callPermissionsPreferences(
                    isHideAlbum: sp?.getBool(LocalConfig.switchHideAlbum),
                    isHideAge: sp?.getBool(LocalConfig.switchHideAge),
                    isHideProfile: value,
                    isShowLocation: sp?.getBool(LocalConfig.switchShowLocation),
                    isVideoCall: sp?.getBool(LocalConfig.switchVideoCall),
                  ).then((value) {
                    setState(() {});
                  });
                },
              ),
            ),
            // const Divider(),
            /*    ListTile(
              title: Text(
                AppLocalizations.of(context)?.video_call??"Video Call",
                style: kRegularTextStyle.copyWith(fontSize: 15),
              ),
              trailing: CupertinoSwitch(
                activeColor: kRedDE,
                value: sp?.getBool(LocalConfig.switchVideoCall) ?? false,
                onChanged: (value) {
                  callPermissionsPreferences(
                    isHideAlbum: sp?.getBool(LocalConfig.switchHideAlbum),
                    isHideAge: sp?.getBool(LocalConfig.switchHideAge),
                    isHideProfile: sp?.getBool(LocalConfig.switchHideProfile),
                    isShowLocation: sp?.getBool(LocalConfig.switchShowLocation),
                    isVideoCall: value,
                  );
                  setState(() {});
                },
              ),
            ),*/
            /*    const Divider(),
            ListTile(
              title: Text(
                AppLocalizations.of(context)?.show_location??"Show Location",
                style: kRegularTextStyle.copyWith(fontSize: 15),
              ),
              trailing: CupertinoSwitch(
                activeColor: kRedDE,
                value: sp?.getBool(LocalConfig.switchShowLocation) ?? false,
                onChanged: (value) {
                  callPermissionsPreferences(
                    isHideAlbum: sp?.getBool(LocalConfig.switchHideAlbum),
                    isHideAge: sp?.getBool(LocalConfig.switchHideAge),
                    isHideProfile: sp?.getBool(LocalConfig.switchHideProfile),
                    isShowLocation: value,
                    isVideoCall: sp?.getBool(LocalConfig.switchVideoCall),
                  );
                  setState(() {});
                },
              ),
            ),*/
            const Divider(),
            ListTile(
              title: Text(
                AppLocalizations.of(context)?.hide_age ?? "Hide Age",
                style: kRegularTextStyle.copyWith(fontSize: 15),
              ),
              trailing: CupertinoSwitch(
                activeTrackColor: kRedDE,
                value: sp?.getBool(LocalConfig.switchHideAge) ?? false,
                onChanged: (value) async {
                  await callPermissionsPreferences(
                    isHideAlbum: sp?.getBool(LocalConfig.switchHideAlbum),
                    isHideAge: value,
                    isHideProfile: sp?.getBool(LocalConfig.switchHideProfile),
                    isShowLocation: sp?.getBool(LocalConfig.switchShowLocation),
                    isVideoCall: sp?.getBool(LocalConfig.switchVideoCall),
                  ).then((value) {
                    setState(() {});
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> callPermissionsPreferences(
      {bool? isHideProfile,
      bool? isHideAlbum,
      bool? isVideoCall,
      bool? isShowLocation,
      bool? isHideAge}) async {
    print("hide album $isHideAlbum");
    print("hide isHideProfile $isHideProfile");
    print("hide isHideAge $isHideAge");
    Map<String, dynamic> jsonData = {
      "isHideProfile": isHideProfile,
      "isHideAlbum": isHideAlbum,
      /* "isVideoCall": sp?.getBool(LocalConfig.switchVideoCall),
      "isShowLocation": sp?.getBool(LocalConfig.switchShowLocation),*/
      "isHideAge": isHideAge
    };
    print("hide $jsonData ");
    EasyLoading.show();
    log(jsonData.toString());
    // showLoader(context);
    await apiProvider.callPermissionsPreferencesApi(jsonData).then((response) {
      // Navigator.pop(context);
      if (response.success == true) {
        permissionsPreferencesModel = response;

        sp?.putBool(LocalConfig.switchHideAlbum, isHideAlbum!);
        sp?.putBool(LocalConfig.switchHideProfile, isHideProfile!);
        sp?.putBool(LocalConfig.switchVideoCall, isVideoCall!);
        sp?.putBool(LocalConfig.switchShowLocation, isShowLocation!);
        sp?.putBool(LocalConfig.switchHideAge, isHideAge!);
        // Navigator.pop(context, true);
      } else {
        sp?.putBool(LocalConfig.switchHideAlbum, false);
        sp?.putBool(LocalConfig.switchHideProfile, false);
        sp?.putBool(LocalConfig.switchVideoCall, false);
        sp?.putBool(LocalConfig.switchShowLocation, false);
        sp?.putBool(LocalConfig.switchHideAge, false);
      }
      EasyLoading.dismiss();
    }).onError((error, stackTrace) {
      EasyLoading.dismiss();
    });
  }

  // bool switchHideAlbum = true;
  // bool switchHideProfile = true;
  // bool switchVideoCall = true;
  // bool switchShowLocation = false;
  // bool switchHideAge = true;

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 0), () async {
      await userOwnProfileApi();
    });
    super.initState();
  }

  Future<void> userOwnProfileApi() async {
    Map<String, dynamic> jsonData = {};
    showLoader(context);
    await apiProvider.callGetOwnProfileApi(jsonData).then((response) {
      Navigator.pop(context);
      if (response.success == true) {
        getOwnProfileModel = response;
        sp?.putBool(LocalConfig.switchHideAlbum,
            getOwnProfileModel?.data?.isHideAlbum ?? false);
        sp?.putBool(LocalConfig.switchHideProfile,
            getOwnProfileModel?.data?.isHideProfile ?? false);
        sp?.putBool(LocalConfig.switchVideoCall,
            getOwnProfileModel?.data?.isVideoCall ?? false);
        sp?.putBool(LocalConfig.switchShowLocation,
            getOwnProfileModel?.data?.isShowLocation ?? false);
        sp?.putBool(LocalConfig.switchHideAge,
            getOwnProfileModel?.data?.isHideAge ?? false);
        sp?.putString(LocalConfig.planType,
            response.data?.package?.subscription?.slug ?? "");
        setState(() {});
      } else {
        log('Something Went Wrong...');
      }
    });
  }
}
