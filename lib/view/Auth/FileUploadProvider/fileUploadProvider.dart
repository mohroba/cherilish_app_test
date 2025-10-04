import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

import '../../../function/image_pick.dart';


class FileUploadProviderModel extends ChangeNotifier {
  List<File?> uploadedImages = [];
  List<String> imageList = [];

  Future<void> init() async {
    uploadedImages = List.generate(6, (_) => null);
    imageList = List.generate(6, (_) => "");
    // imageList.clear();
    notifyListeners();
  }

  Future<XFile?> pickImage(ImageSource source) async {
    return await ImageFunction.pickImage(source);
  }

  void updateImageList() {
    imageList = uploadedImages.map((file) => file?.path ?? "").toList();
  }

  XFile? profilePicture;

}



