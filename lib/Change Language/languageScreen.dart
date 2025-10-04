// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';
import 'dart:ui';

import 'package:cherlish/Change%20Language/view/widgets/language_card.dart';
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../main.dart';
import '../utils/app_colors.dart';
import '../utils/text_style.dart';
import '../view/Profile/Profile_Edit_Provider/profile_edit_provider.dart';
import 'AppLanguageProvider.dart';
import 'Model/LanguageStaticModel.dart';

class ChangeLanguageScreen extends StatefulWidget {
  final bool isFromSignUp;
  const ChangeLanguageScreen({
    super.key,
    this.isFromSignUp = false,
  });

  @override
  State<ChangeLanguageScreen> createState() => _ChangeLanguageScreenState();
}

class _ChangeLanguageScreenState extends State<ChangeLanguageScreen> {
  late int selectedLanguage;

  @override
  void initState() {
    super.initState();
    initSharedPreferences();
  }

  void initSharedPreferences() async {
    String? savedLanguageCode = sp?.getString(LocalConfig.languageCode);

    // Todo:  If no language is saved, set the device language
    if (savedLanguageCode == null) {
      String deviceLanguage = window.locale.languageCode;
      selectedLanguage = languageListModel
          .indexWhere((lang) => lang.languageCode == deviceLanguage);
    } else {
      // Todo: Use the saved language
      selectedLanguage = languageListModel
          .indexWhere((lang) => lang.languageCode == savedLanguageCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppLanguageProvider>(builder: (context, value, child) {
      return SizedBox(
        child: Scaffold(
          backgroundColor: kBackground,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: kRedDE,
            automaticallyImplyLeading: false,
            title: Row(
              children: [
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                      if (!widget.isFromSignUp) {
                        context.read<ProfileEditProvider>().userOwnProfileApi();
                      }
                    },
                    child: const Icon(Icons.arrow_back)),
                widthGap(10.0),
                Text(
                  AppLocalizations.of(context)?.change_language ??
                      "Change Language",
                  style: kRegularTextStyle.copyWith(fontSize: 15),
                ),
              ],
            ),
          ),
          body: GridView.count(
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            crossAxisCount: 2,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            childAspectRatio: 16 / 11,
            children: List.generate(languageListModel.length, (index) {
              return LanguageCard(
                onTap: () {
                  sp?.putString(LocalConfig.languageCode,
                      languageListModel[index].languageCode ?? "");
                  setState(() {
                    selectedLanguage = index;
                    log("Language Code ${sp?.getString(LocalConfig.languageCode)}");
                  });
                  value.changeLanguage(
                      Locale(languageListModel[index].languageCode ?? ""));
                },
                isSelected: selectedLanguage == index,
                name: languageListModel[index].name ?? "",
                languageName: languageListModel[index].languageName ?? "",
                image: languageListModel[index].image ?? "",
                color1: languageListModel[index].color ?? Colors.transparent,
                color2: languageListModel[index].color ?? Colors.transparent,
              );
            }),
          ),
        ),
      );
    });
  }
}
