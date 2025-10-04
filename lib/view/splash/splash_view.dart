import 'dart:developer';
import 'dart:ui';

import 'package:cherlish/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:provider/provider.dart';

import '../../Change Language/AppLanguageProvider.dart';
import '../../Netowork Service/local_service/local_config.dart';
import '../../Netowork Service/notification_service.dart';
import '../../main.dart';
import '../../utils/app_colors.dart';
import '../../widget/bottom_nav.dart';
import '../Auth/signup_view.dart';
import '../onboarding/onboarding_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  late AppLanguageProvider appLanguageProvider;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kRedE9,
      body: Center(
        child: Image.asset(
          kSplash,
          scale: 10,
        ),
      ),
    );
  }

  // Todo checkBioMetric
/*  Future<void> checkBioMetric() async {
    try {
      final LocalAuthentication auth = LocalAuthentication();
      bool isAuthenticated = false;
      while (!isAuthenticated) {
        final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
        final bool canAuthenticate = canAuthenticateWithBiometrics || await auth.isDeviceSupported();
        if (canAuthenticate) {
          final List<BiometricType> availableBiometrics = await auth.getAvailableBiometrics();
          if (availableBiometrics.isNotEmpty) {
            if (availableBiometrics.contains(BiometricType.strong) || availableBiometrics.contains(BiometricType.face)) {
              isAuthenticated = await auth.authenticate(
                localizedReason: 'Scan your fingerprint (or face or whatever) to authenticate',
                options: const AuthenticationOptions(stickyAuth: true, biometricOnly: true, useErrorDialogs: true),
              );
              if (isAuthenticated) {
                Navigator.pushAndRemoveUntil(
                  navigator.currentContext!,
                  MaterialPageRoute(builder: (context) => const OnBoardingView()),
                      (route) => false,
                );
              }
            }
          } else {
            Fluttertoast.showToast(msg:  AppLocalizations.of(context)?.biometric_not_set_up??'Biometric not set up\nPlease lock your device with face/pattern/fingerprint first.');
            isAuthenticated = true;
          }
        } else {
          isAuthenticated = true;
        }
      }
    } on Exception catch (e) {
      log("Catch ----- $e");
      Navigator.pushAndRemoveUntil(
        navigator.currentContext!,
        MaterialPageRoute(builder: (context) => const SignUpView()),
            (route) => false,
      );
    }
  }*/

  Future<void> checkBioMetric() async {
    try {
      final LocalAuthentication auth = LocalAuthentication();
      bool isAuthenticated = false;
      int failedAttempts = 0;

      print("print called $failedAttempts");
      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await auth.isDeviceSupported();
      if (canAuthenticate) {
        final List<BiometricType> availableBiometrics =
            await auth.getAvailableBiometrics();
        if (availableBiometrics.isNotEmpty) {
          if (availableBiometrics.contains(BiometricType.strong) ||
              availableBiometrics.contains(BiometricType.face)) {
            isAuthenticated = await auth
                .authenticate(
              localizedReason:
                  'Scan your fingerprint (or face or whatever) to authenticate',
              options: const AuthenticationOptions(
                  stickyAuth: true, biometricOnly: true, useErrorDialogs: true),
            )
                .then((value) {
              print("value on biomatric $value");
              if (!isAuthenticated) {
                failedAttempts++;
              }
              if (!value) {
                // Failed to authenticate after multiple attempts, redirect to login screen
                Navigator.pushAndRemoveUntil(
                  navigator.currentContext!,
                  MaterialPageRoute(builder: (context) => const SignUpView()),
                  (route) => false,
                );
              }
              return value;
            });
          }
        } else {
          // Fluttertoast.showToast(
          //     msg: AppLocalizations.of(context)?.biometric_not_set_up ??
          //         'Biometric not set up\nPlease lock your device with face/pattern/fingerprint first.');
          isAuthenticated = true;
        }
      } else {
        isAuthenticated = true;
      }
    } on Exception catch (e) {
      log("Catch ----- $e");
      Navigator.pushAndRemoveUntil(
        navigator.currentContext!,
        MaterialPageRoute(builder: (context) => const SignUpView()),
        (route) => false,
      );
    }
  }

  void initSharedPreferences() async {
    String? savedLanguageCode = sp?.getString(LocalConfig.languageCode);
    String deviceLanguage = "";

    // Todo: If no language is saved, set the device language
    if (savedLanguageCode == null) {
      deviceLanguage = window.locale.languageCode;
      log("language =================> $deviceLanguage");
      sp?.putString(LocalConfig.languageCode, deviceLanguage.toString());
      log("sp?.getString(LocalConfig.languageCode)>>>>>>>>>>>>>>${sp?.getString(LocalConfig.languageCode)}");
      appLanguageProvider.changeLanguage(Locale(deviceLanguage));
    } else {
      // Todo: Use the saved language
      appLanguageProvider.changeLanguage(Locale(savedLanguageCode));
    }
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () async {
      // context.read<ContactProvider>().askPermissions(context: context);
      await NotificationService.instence.registerNotification();
      appLanguageProvider =
          Provider.of<AppLanguageProvider>(context, listen: false);
      initSharedPreferences();
      if (sp?.getString(LocalConfig.dynamicLinkKey) != null &&
          sp?.getString(LocalConfig.dynamicLinkKey) == 'profile') {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const BottomBarScreen()),
            (route) => false);
        sp?.remove(LocalConfig.dynamicLinkKey);
        return;
      }

      if (sp!.getBool(LocalConfig.isLogin) == true) {
        await checkBioMetric();
      }
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const OnBoardingView()),
          (route) => false);
    });
  }
}
