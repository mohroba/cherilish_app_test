import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../Netowork Service/local_service/local_config.dart';
import '../Response Model/AllCategoryModel.dart';
import '../Response Model/AuthModel/YourBasicDetailsModel.dart';
import '../main.dart';
import '../view/Auth/select_gender_view.dart';
import '../widget/loader.dart';

enum HeightUnit { ft, cm }

class RegisterProvider extends ChangeNotifier {
  final dateController = TextEditingController();
  final selectGender = TextEditingController();
  final selectLooking = TextEditingController();
  final maritalController = TextEditingController();
  final religionController = TextEditingController();
  final qualificationController = TextEditingController();
  final professionController = TextEditingController();
  final addressController = TextEditingController();
  String countryCode = "46";
  String? selectedDate;
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final emailAddress = TextEditingController();

  YourBasicDetailsModel? yourBasicDetailsModel;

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
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  HeightUnit selectedUnit = HeightUnit.cm;

  TextEditingController heightController = TextEditingController();

  int ft = 0;

  int inches = 0;

  String cm = "";

  String heightUnit = "cm";

  String? weightUnit = "kg";

  // Todo: Weight

  WeightUnit selectedWeightUnit = WeightUnit.kg;

  TextEditingController weightController = TextEditingController();

  int? kg;

  double? lb;

  void clearRegisterData() {
    firstName.text = "";
    lastName.text = "";
    emailAddress.text = "";
    selectGender.text = "";
    selectedDate = "";
    religionController.text = "";
    heightController.text = "";
    maritalController.text = "";
    weightController.text = "";
    weightUnit = "";
  }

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
  // Todo:

  Future<void> callAllCategory() async {
    Map<String, dynamic> jsonData = {};
    showLoader(navigator.currentContext!);
    await apiProvider.callCategoryListApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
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
      log("message==========${weightController.text}");
    } else if (selectedWeightUnit == WeightUnit.lb) {
      double kilograms = double.parse(weightController.text.split(' ')[0]);
      kgToPounds(kilograms);
      log("message==========${weightController.text}");
    }

    notifyListeners();
  }

  void clearData() {
    firstName.clear();
    lastName.clear();
    selectGender.clear();
    dateController.clear();
    religionController.clear();
    maritalController.clear();
    heightController.clear();
    selectedGenderID = "";
    selectedMaritalId = "";
    selectedProfileID = "";
    selectedReligionId = "";
    selectedDate = "";
    heightUnit = "";
    weightController.clear();
    weightUnit = "";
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
    dateController.clear();
    selectGender.clear();
    selectLooking.clear();
    maritalController.clear();
    religionController.clear();
    qualificationController.clear();
    professionController.clear();
    addressController.clear();
    super.dispose();
  }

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
    lb = kilograms * 2.20462;
    weightController.text = '$lb';
    print("lb value==== $lb lb");
    print(" weightController.text ==== ${weightController.text}");
    notifyListeners();
  }

  void poundsToKg(double pounds) {
    log("poundsToKg--------->$pounds");
    kg = pounds ~/ 2.20462;
    weightController.text = '$kg';
    log("message==========${weightController.text}");

    notifyListeners();
  }

  // Todo:

  Future<void> registerApi() async {
    bool isValidEmail(String email) {
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

      return emailRegex.hasMatch(email);
    }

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
    } else if (emailAddress.text.isEmpty) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_an_email ??
              'Please Enter Email.');
    } else if (emailAddress.text.isNotEmpty &&
        !isValidEmail(emailAddress.text)) {
      Fluttertoast.showToast(
          msg: AppLocalizations.of(navigator.currentContext!)
                  ?.please_enter_a_valid_email ??
              'Please Enter a Valid Email');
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
        "firstName": firstName.text.trim(),
        "lastName": lastName.text.trim(),
        "email": emailAddress.text.trim(),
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
      EasyLoading.show();
      await apiProvider.callYourBasicDetailsApi(jsonData).then((response) {
        EasyLoading.dismiss();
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
        } else if (response.success == false) {
          Fluttertoast.showToast(msg: response.message ?? "");
        }
      }).onError((error, stackTrace) {
        EasyLoading.dismiss();
      });
    }
    return;
  }
}

enum WeightUnit { kg, lb }
