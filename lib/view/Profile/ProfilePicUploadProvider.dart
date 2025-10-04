import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

import '../../../function/image_pick.dart';


class ProfilePicProviderModel extends ChangeNotifier {
  XFile? profilePicture;



  Future<XFile?> pickImage(ImageSource source) async {
    return await ImageFunction.pickImage(source);
  }

}