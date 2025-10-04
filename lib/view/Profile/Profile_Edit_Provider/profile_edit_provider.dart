import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cherlish/Response%20Model/AllCategoryModel.dart';
import 'package:cherlish/Response%20Model/AuthModel/YourBasicDetailsModel.dart';
import 'package:cherlish/Response%20Model/GetOwnProfileModel.dart';
import 'package:cherlish/Response%20Model/UpdateProfileModel.dart';
import 'package:cherlish/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../Change Language/AppLanguageProvider.dart';
import '../../../Netowork Service/apis.dart';
import '../../../Netowork Service/local_service/local_config.dart';
import '../../../Response Model/FileUploadModel.dart';
import '../../../function/image_pick.dart';
import '../../../widget/loader.dart';
import '../../Auth/select_gender_view.dart';
import '../../onboarding/onboarding_view.dart';

enum HeightUnit { ft, cm }

class ProfileEditProvider extends ChangeNotifier {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final dateController = TextEditingController();
  final bioController = TextEditingController();
  final selectProfileType = TextEditingController();
  final selectGender = TextEditingController();
  final selectLooking = TextEditingController();
  final maritalController = TextEditingController();
  final religionController = TextEditingController();
  final qualificationController = TextEditingController();
  final professionController = TextEditingController();
  final addressController = TextEditingController();
  String country = "";
  bool isSelected = true;
  bool isFormat = false;
  var heightFeet = 0.0;
  int currentIndex = -1;
  String countryCode = "46";
  String? selectedDate;
  bool isEditing = false;

  String? latitude;
  String? longitude;

  final firstName = TextEditingController();
  final lastName = TextEditingController();

  UpdateProfileModel? updateProfileModel;

  GetOwnProfileModel? getOwnProfileModel;
  List<InterestsData> interests = [];
  List<String> media = [];
  String? selectedProfileID;
  String? selectedGenderID;
  String? selectedProfessionId;
  String? selectedLookingID;
  String? selectedMaritalId;
  String? selectedQualificationId;
  String? selectedReligionId;
  String profileImageUpdate = "";
  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ All Category List Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  AllCategoryModel? allCategoryModel;

  List<TagsList> tagsList = [];
  List<GenderList> genderList = [];
  List<MaritalList> maritalList = [];
  List<LookingforList> lookingforList = [];
  List<ReligionList> religionList = [];
  List<QualificationList> qualificationList = [];
  List<ProfessionList> professionList = [];
  List<String> profileTagsList = [];

  List<String> allGenderList = [];
  List<String> allColorList = [];
  List<String> allMaritalList = [];
  List<String> allLookingForList = [];
  List<String> allReligionList = [];
  List<String> allQualificationList = [];
  List<String> allProfessionList = [];
  FileUploadModel? fileUploadModel;

  XFile? profilePicture;

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤  register  Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  YourBasicDetailsModel? yourBasicDetailsModel;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  HeightUnit selectedUnit = HeightUnit.cm;

  TextEditingController heightController = TextEditingController();

  int ft = 0;

  int inches = 0;

  String cm = "";

  String heightUnit = "cm";

  String? weightUnit = "kg";

  String userGmail = "";
  bool isEmailVerified = false;

  void updateGmailVerified(bool val) {
    isEmailVerified = val;
    notifyListeners();
  }

  void updateUserEmailAddress(String address) {
    userGmail = address;
  }

  // Todo: Weight

/*  WeightUnit selectedWeightUnit = WeightUnit.kg;
  TextEditingController weightController = TextEditingController();
  int? kg;
  int? gm;
  double? lb;

  kgToPounds(double kilograms) {
    lb = kilograms * 2.20462;
    weightController.text = '$lb';
    print("lb value==== $lb lb");
    print(" weightController.text ==== ${weightController.text}");
    notifyListeners();
  }

  poundsToKg(double pounds) {
    log("poundsToKg--------->$pounds");
    kg = pounds ~/ 2.20462;
    weightController.text = '$kg';
    log("message==========${weightController.text}");

    notifyListeners();
  }

  void checkWeightUnit() {
    if (selectedWeightUnit == WeightUnit.kg) {
      double pounds = double.parse(weightController.text.split(' ')[0]);
      poundsToKg(pounds);
      log("message==========${weightController.text}");
    } else if (selectedWeightUnit == WeightUnit.lb) {
      double kilograms = double.parse(weightController.text.split(' ')[0]);
      kgToPounds(kilograms);
      log("message==========${weightController.text}");
    }

    notifyListeners();
  }*/

  WeightUnit selectedWeightUnit = WeightUnit.kg;

  TextEditingController weightController = TextEditingController();

  int? kg;

  int? gm;

  double? lb;

  void allGender() {
    allGenderList.clear();
    for (var element in genderList) {
      allGenderList.add(element.name ?? '');
    }
    log("allGenderList:- $allGenderList");
  }

  void allLooking() {
    allLookingForList.clear();
    for (var element in lookingforList) {
      allLookingForList.add(element.name ?? '');
    }
    log("allLookingForList:- $allLookingForList");
  }

  void allMarital() {
    allMaritalList.clear();
    for (var element in maritalList) {
      allMaritalList.add(element.name ?? '');
    }
    log("allMaritalList:- $allMaritalList");
  }

  void allProfession() {
    allProfessionList.clear();
    for (var element in professionList) {
      allProfessionList.add(element.name ?? '');
    }
    log("allProfessionList:- $allProfessionList");
  }

  void allProfileTypeList() {
    profileTagsList.clear();
    for (var element in tagsList) {
      profileTagsList.add(element.title ?? '');
    }
    log("profileTagsList:- $profileTagsList");
  }

  void allQualification() {
    allQualificationList.clear();
    for (var element in qualificationList) {
      allQualificationList.add(element.name ?? '');
    }
    log("allQualificationList:- $allQualificationList");
  }

  void allReligion() {
    allReligionList.clear();
    for (var element in religionList) {
      allReligionList.add(element.name ?? '');
    }
    log("allReligionList:- $allReligionList");
  }

  Future<void> callAllCategory() async {
    Map<String, dynamic> jsonData = {};
    EasyLoading.show();
    await apiProvider.callCategoryListApi(jsonData).then((response) {
      EasyLoading.dismiss();

      if (response.success == true) {
        allCategoryModel = response;
        tagsList = response.data?.tagsList ?? [];
        genderList = response.data?.genderList ?? [];

        maritalList = response.data?.maritalList ?? [];
        lookingforList = response.data?.lookingforList ?? [];
        religionList = response.data?.religionList ?? [];
        qualificationList = response.data?.qualificationList ?? [];
        professionList = response.data?.professionList ?? [];
        allProfileTypeList();
        allGender();
        allMarital();
        allLooking();
        allReligion();
        allQualification();
        allProfession();
        notifyListeners();
        //
      } else {
        log('Something Went Wrong...');
      }
    }).onError((error, stackTrace) {
      EasyLoading.dismiss();
    }).whenComplete(() {
      EasyLoading.dismiss();
    });
  }

  void checkHeightUnit() {
    if (selectedUnit == HeightUnit.ft) {
      int inchess = (double.parse(heightController.text) ~/ 2.54).toInt();
      cmToInches(inchess);
      heightController.text = '$ft\' $inches"';
      notifyListeners();
    } else if (selectedUnit == HeightUnit.cm) {
      log(heightController.text);
      inchesToCm();
      notifyListeners();
    }
  }

  void checkWeightUnit() {
    if (selectedWeightUnit == WeightUnit.kg) {
      double pounds = double.parse(weightController.text.split(' ')[0]);
      poundsToKg(pounds);
      print("message==========${weightController.text}");
    } else if (selectedWeightUnit == WeightUnit.lb) {
      double kilograms = double.parse(weightController.text.split(' ')[0]);
      kgToPounds(kilograms);
      print("message==========${weightController.text}");
    }

    notifyListeners();
  }

  void cmToInches(inchess) {
    log("cmToInches====$inchess");
    ft = inchess ~/ 12;
    inches = inchess % 12;
    log("inches====$inches");
    heightController.text = ("${ft.toString()}.${inches.toString()}");

    log('vfffffffffff ${heightController.text}');
    notifyListeners();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    firstNameController.clear();
    lastNameController.clear();
    phoneController.clear();
    emailController.clear();
    dateController.clear();
    bioController.clear();
    selectProfileType.clear();
    selectGender.clear();
    selectLooking.clear();
    maritalController.clear();
    religionController.clear();
    qualificationController.clear();
    professionController.clear();
    addressController.clear();
    super.dispose();
  }

  // Todo: Height

  String heightSelectedUnit(heightUnitText) {
    String heightText = '';
    if (heightUnitText == "ft") {
      int inchesTotal = (ft * 12) + inches;
      cm = (inchesTotal * 2.54).toStringAsPrecision(5);
      heightText = cm;
      log(' heightText.text $heightText');
      notifyListeners();
    } else if (heightUnitText == "cm") {
      heightText = heightController.text;
      notifyListeners();
    }
    return heightText;
  }

  void inchesToCm() {
    int inchesTotal = (ft * 12) + inches;
    cm = (inchesTotal * 2.54).toStringAsPrecision(5);
    heightController.text = cm;
    log(' heightController.text ${heightController.text}');
    notifyListeners();
  }

  void kgToPounds(double kilograms) {
    lb = (kilograms * 2.20462).roundToDouble();
    weightController.text = '$lb';
    print("lb value==== $lb lb");
    print(" weightController.text ==== ${weightController.text}");
    notifyListeners();
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ LogOut Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<void> logout() async {
    Map<String, dynamic> jsonData = {};
    showLoader(navigator.currentContext!);
    await apiProvider.callLogoutApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        sp?.putBool(LocalConfig.isLogin, false);
        sp?.remove(LocalConfig.isLogin);
        sp?.remove(LocalConfig.token);
        sp?.remove(LocalConfig.profileTag);
        sp?.remove(LocalConfig.userId);
        sp?.putString(LocalConfig.languageCode, "en");
        navigator.currentContext!
            .read<AppLanguageProvider>()
            .changeLanguage(const Locale("en"));
        Navigator.pushAndRemoveUntil(
            navigator.currentContext!,
            MaterialPageRoute(
              builder: (context) => const OnBoardingView(),
            ),
            (route) => false);
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  void pickAndUploadImage() {
    pickImage(ImageSource.gallery).then((value1) {
      if (value1 != null) {
        log("Image Upload ${value1.path}");
        profilePicUpload(imageFile: File(value1.path));
      }
    });
  }

  Future<XFile?> pickImage(ImageSource source) async {
    return await ImageFunction.pickImage(source);
  }

  void poundsToKg(double pounds) {
    kg = (pounds / 2.20462).round();
    weightController.text = '$kg';
    print("message==========${weightController.text}");
    notifyListeners();
  }

  Future<Map<String, dynamic>?> profilePicUpload(
      {required File imageFile}) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(ApiConfig.fileUpload),
      );
      showLoader(navigator.currentContext!);
      // Attach the image file
      request.files.add(
        http.MultipartFile(
          'image',
          imageFile.readAsBytes().asStream(),
          imageFile.lengthSync(),
          filename: 'profile_image.jpg',
        ),
      );
      var response = await request.send();
      if (response.statusCode == 200) {
        Navigator.pop(navigator.currentContext!);
        var responseData = await response.stream.bytesToString();
        log('Upload successful: $responseData');

        final decodedData = json.decode(responseData);

        profileImageUpdate = decodedData["data"]["upload"];
        notifyListeners();
      } else {
        log('Upload failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      log('Error uploading image: $e');
    }
    return null;
  }

  Future<void> registerApi() async {
    if (firstName.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_first_name ??
              'Please Enter First Name.');
    } else if (lastName.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_last_name ??
              'Please Enter Last Name.');
    } else if (selectGender.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_select_gender ??
              'Please Select Gender.');
    } else if (dateController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_dob ??
              'Please Enter DOB.');
    } else if (heightController.toString().isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_height ??
              'Please Enter Height.');
    } else {
      Map<String, dynamic> jsonData = {
        "firstName": firstName.text,
        "lastName": lastName.text,
        "gender": selectedGenderID,
        "maritalStatus": selectedMaritalId,
        "profileType": selectedProfileID,
        "religion": selectedReligionId,
        "dob": selectedDate,
        "height": heightSelectedUnit(heightUnit),
        "heightUnit": heightUnit,
        "weight": weightController.text,
        "weightUnit": weightUnit,
      };
      showLoader(navigator.currentContext!);
      await apiProvider.callYourBasicDetailsApi(jsonData).then((response) {
        Navigator.pop(navigator.currentContext!);

        if (response.success == true) {
          yourBasicDetailsModel = response;
          Navigator.push(
            navigator.currentContext!,
            MaterialPageRoute(
              builder: (context) => const GenderView(),
            ),
          );
          sp?.putString(LocalConfig.userId, response.data?.id ?? "");
          notifyListeners();
        } else if (response.success == false) {}
      });
    }
    return;
  }

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Update Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<void> updateProfileApi() async {
    bool isValidEmail(String email) {
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

      return emailRegex.hasMatch(email);
    }

    double? parsedLatitude = latitude != null && latitude!.isNotEmpty
        ? double.tryParse(latitude!)
        : null;
    double? parsedLongitude = longitude != null && longitude!.isNotEmpty
        ? double.tryParse(longitude!)
        : null;
    if (firstNameController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_first_name ??
              'Please Enter First Name.');
    } else if (lastNameController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_last_name ??
              'Please Enter Last Name.');
    }
    // else if (emailController.text.isEmpty) {
    //   Fluttertoast.showToast(
    //       msg: AppLocalizations.of(navigator.currentContext!)
    //               ?.please_enter_an_email ??
    //           'Please Enter Email');
    // }
    else if (emailController.text.isNotEmpty &&
        !isValidEmail(emailController.text)) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_a_valid_email ??
              'Please Enter a Valid Email');
    } else {
      Map<String, dynamic> jsonData = {
        "firstName": firstNameController.text.trim(),
        // "dialCode": countryCode,
        "lastName": lastNameController.text.trim(),
        "gender": selectedGenderID ?? getOwnProfileModel?.data?.gender?.id,
        "lookingFor":
            selectedLookingID ?? getOwnProfileModel?.data?.lookingFor?.id,
        "email": emailController.text.trim(),
        "profileType":
            selectedProfileID ?? getOwnProfileModel?.data?.profileType?.id,
        "profession":
            selectedProfessionId ?? getOwnProfileModel?.data?.profession?.id,
        "qualification": selectedQualificationId ??
            getOwnProfileModel?.data?.qualification?.id,
        "dob": (selectedDate != null || isFormat == true)
            ? selectedDate
            : (getOwnProfileModel?.data?.dob ?? dateController.text),
        "bio": bioController.text.trim(),
        "profilePic": profileImageUpdate,
        "height": heightSelectedUnit(heightUnit),
        "maritalStatus":
            selectedMaritalId ?? getOwnProfileModel?.data?.maritalStatus?.id,
        "religion":
            selectedReligionId ?? getOwnProfileModel?.data?.religion?.id,
        "lat": parsedLatitude,
        "long": parsedLongitude,
        "address": addressController.text,
        "country": country,
        "heightUnit": heightUnit,
        "weight": weightController.text,
        "weightUnit": weightUnit,
      };
      print(jsonData.toString());

      EasyLoading.show();
      await apiProvider.callUpdateProfileApi(jsonData).then((response) {
        EasyLoading.dismiss();
        if (response.success == true) {
          updateProfileModel = response;
          sp?.putString(
              LocalConfig.profileTag, response.data?.profileType?.id ?? "");
          Navigator.pop(navigator.currentContext!, true);
        } else {}
      }).onError((error, stackTrace) {
        EasyLoading.dismiss();
      });
    }
    return;
  }

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Own Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<void> userOwnProfileApi() async {
    Map<String, dynamic> jsonData = {};
    EasyLoading.show();
    await apiProvider.callGetOwnProfileApi(jsonData).then((response) {
      EasyLoading.dismiss();
      if (response.success == true) {
        getOwnProfileModel = response;
        updateUserEmailAddress(getOwnProfileModel?.data?.email ?? "");

        interests = response.data?.interests ?? [];
        media = response.data?.media ?? [];
        firstNameController.text = getOwnProfileModel?.data?.firstName ?? "";
        lastNameController.text = getOwnProfileModel?.data?.lastName ?? "";
        phoneController.text = getOwnProfileModel?.data?.mobileNumber ?? "";
        bioController.text = getOwnProfileModel?.data?.bio ?? "";
        emailController.text = getOwnProfileModel?.data?.email ?? "";
        selectProfileType.text =
            getOwnProfileModel?.data?.profileType?.title.toString() ?? "";
        selectGender.text =
            getOwnProfileModel?.data?.gender?.name.toString() ?? "";
        selectLooking.text =
            getOwnProfileModel?.data?.lookingFor?.name?.toString() ?? "";
        dateController.text = getOwnProfileModel?.data?.dob != null
            ? DateFormat('dd-MM-yyyy')
                .format(DateTime.parse(getOwnProfileModel?.data?.dob ?? ""))
            : "";
        maritalController.text =
            getOwnProfileModel?.data?.maritalStatus?.name?.toString().trim() ??
                "";
        religionController.text =
            getOwnProfileModel?.data?.religion?.name?.toString().trim() ?? "";
        addressController.text = getOwnProfileModel?.data?.address ?? "";
        qualificationController.text =
            getOwnProfileModel?.data?.qualification?.name ?? "";
        professionController.text =
            getOwnProfileModel?.data?.profession?.name ?? "";
        heightController.text =
            "${getOwnProfileModel?.data?.height.toString()}";
        weightController.text =
            "${getOwnProfileModel?.data?.weight.toString()}";
        heightUnit = "${getOwnProfileModel?.data?.heightUnit.toString()}";
        weightUnit = "${getOwnProfileModel?.data?.weightUnit.toString()}";
        profileImageUpdate = getOwnProfileModel?.data?.profilePic ?? "";
        // longitude = getOwnProfileModel?.data?.long??"";
        // latitude = getOwnProfileModel?.data?.lat??"";
        notifyListeners();
        log("selectProfileType.text ${selectProfileType.text}");
        log("getOwnProfileModel?.data?.profileType?.title.toString() ${getOwnProfileModel?.data?.profileType?.title.toString()}");
        log("selectGender.text ${selectGender.text}");
        log("selectLooking.text ${selectLooking.text}");
        sp?.putBool(
            LocalConfig.isPremium, response.data?.package?.isPremium ?? false);
        sp?.putString(LocalConfig.userProfile, response.data?.profilePic ?? "");
        sp?.putString(LocalConfig.fullName,
            "${response.data?.firstName ?? ""} ${response.data?.lastName ?? ""}");
        sp?.putString(LocalConfig.planType,
            response.data?.package?.subscription?.slug ?? "");
      } else {
        log('Something Went Wrong...');
      }
    }).onError((error, stackTrace) {
      EasyLoading.dismiss();
    });
  }
}

enum WeightUnit { kg, lb }
