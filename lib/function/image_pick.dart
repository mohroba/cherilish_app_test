import 'dart:io';
import 'dart:math';

import 'package:cherlish/main.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

/*Future<CroppedFile> cropImage(File imageFile) async {
  CroppedFile? croppedFile  = await ImageCropper.cropImage(

}*/

Future<CroppedFile?> cropImage(File imageFile) async {
  CroppedFile? croppedFile = await ImageCropper().cropImage(
    compressQuality: 100,
    aspectRatio: const CropAspectRatio(ratioX: 5, ratioY: 5),
    sourcePath: imageFile.path,
    cropStyle: CropStyle.circle,
    aspectRatioPresets: Platform.isAndroid
        ? [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9,
            CropAspectRatioPreset.ratio5x4, // Additional aspect ratio
            CropAspectRatioPreset.ratio7x5,
          ]
        : [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio5x3,
            CropAspectRatioPreset.ratio5x4,
            CropAspectRatioPreset.ratio7x5,
            CropAspectRatioPreset.ratio16x9
          ],
    uiSettings: [
      AndroidUiSettings(
          toolbarTitle:
              AppLocalizations.of(navigator.currentContext!)?.crop_your_image ??
                  'Crop your image',
          activeControlsWidgetColor: kRedDE,
          toolbarColor: kRedDE,
          toolbarWidgetColor: kPureWhite,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false),
      IOSUiSettings(
        title:
            AppLocalizations.of(navigator.currentContext!)?.crop_your_image ??
                'Crop your image',
      ),
      WebUiSettings(
        context: navigator.currentContext!,
      ),
    ],
  );

  return croppedFile;
}

class ImageFunction {
  static String getFileSizeString({required int bytes, int decimals = 0}) {
    const suffixes = ["b", "kb", "mb", "gb", "tb"];
    var i = (log(bytes) / log(1024)).floor();
    return ((bytes / pow(1024, i)).toStringAsFixed(decimals)) + suffixes[i];
  }

  static Future<XFile?> pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);
    return image;
  }
}
