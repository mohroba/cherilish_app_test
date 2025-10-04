/*
import 'dart:ui';

import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:flutter/cupertino.dart';
import '../main.dart';

class AppLanguageProvider extends ChangeNotifier {
  Locale appLocale = const Locale('en');
  Locale get appLocalData => appLocale;

  fetchLocale() async {
    if (sp?.getString(LocalConfig.languageCode) == null) {
      appLocale = const Locale('en');

      return Null;
    }
    appLocale = Locale(sp?.getString(LocalConfig.languageCode));
    return Null;
  }

  void changeLanguage(Locale type) async {
    if (appLocale == type) {
      return;
    }
    appLocale = type;
    appLocale = appLocalData;
    notifyListeners();
    sp?.putString(LocalConfig.languageCode, appLocale.languageCode);

   
  }
   void setDeviceLanguage() {
    // Retrieve the device's language
    String deviceLanguage = window.locale.languageCode;

    // Set the app's language based on the device's language
    if (deviceLanguage.isNotEmpty) {
      appLocale = Locale(deviceLanguage);
      notifyListeners();
    }
  }
}
*/

import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguageProvider extends ChangeNotifier {
  Locale appLocale = const Locale('en');
  SharedPreferences? sp;

  AppLanguageProvider() {
    fetchLocale();
  }

  Future<void> fetchLocale() async {
    sp = await SharedPreferences.getInstance();

    String deviceLanguage = window.locale.languageCode;

    if (sp?.getString('languageCode') != null) {
      appLocale = Locale(sp?.getString('languageCode') ?? 'en');
    } else {
      appLocale = Locale(deviceLanguage);
    }

    notifyListeners();
  }

  void changeLanguage(Locale newLocale) {
    if (appLocale == newLocale) {
      return;
    }
    appLocale = newLocale;
    notifyListeners();
    sp?.setString('languageCode', appLocale.languageCode);
  }
}
