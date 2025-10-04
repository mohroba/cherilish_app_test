import 'package:flutter_easyloading/flutter_easyloading.dart';

class LoaderProvider {
  static final LoaderProvider _instance = LoaderProvider._privateConstructor();

  static LoaderProvider get instance => _instance;

  LoaderProvider._privateConstructor();

  void hideLoader() {
    EasyLoading.dismiss();
  }

  // Method to show the loader
  void showLoader() {
    EasyLoading.show();
  }
}
