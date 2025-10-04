import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../Response Model/AllCategoryModel.dart';
import '../../Response Model/UsersListModel.dart';
import '../../main.dart';
import '../../widget/loader.dart';

class FilterProvider extends ChangeNotifier {
  final locationController = TextEditingController();
  String? selectedProfileID;
  String? colorId;
  String? selectedGenderID;
  String? selectedProfessionId;
  String? selectedLookingID;
  String? selectedMaritalId;
  String? selectedQualificationId;
  String? selectedReligionId;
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

  bool isSelected = true;
  bool isFormat = false;
  double heightFeet = 0.0;
  int currentIndex = -1;
  String countryCode = "46";
  String? selectedDate;
  bool isEditing = false;

  RangeValues ageRangeValues = const RangeValues(18.0, 70);
  RangeValues heightRangeValues = const RangeValues(0.0, 300);

  var latitude;
  var longitude;

//  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ All Category List Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  AllCategoryModel? allCategoryModel;
  List<TagsList> tagsList = [];
  List<GenderList> genderList = [];
  List<ColorList> colorList = [];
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

  UsersListModel? usersListModel;

  bool isLoading = false;
  bool isFilterApplied = false;

  void allColor() {
    allColorList.clear();
    for (var element in colorList) {
      allColorList.add(element.code ?? '');
    }
    print("allColorList:- $allColorList");
  }

  void updateIsFIlterApplied(bool val) {
    isFilterApplied = val;
    notifyListeners();
  }

  void allGender() {
    allGenderList.clear();
    for (var element in genderList) {
      allGenderList.add(element.name ?? '');
    }
    print("allGenderList:- $allGenderList");
  }

  void allLooking() {
    allLookingForList.clear();
    for (var element in lookingforList) {
      allLookingForList.add(element.name ?? '');
    }
    print("allLookingForList:- $allLookingForList");
  }

  void allMarital() {
    allMaritalList.clear();
    for (var element in maritalList) {
      allMaritalList.add(element.name ?? '');
    }
    print("allMaritalList:- $allMaritalList");
  }

  void allProfession() {
    allProfessionList.clear();
    for (var element in professionList) {
      allProfessionList.add(element.name ?? '');
    }
    print("allProfessionList:- $allProfessionList");
  }

  void allProfileTypeList() {
    profileTagsList.clear();
    for (var element in tagsList) {
      profileTagsList.add(element.title ?? '');
    }
    print("profileTagsList:- $profileTagsList");
  }

  void allQualification() {
    allQualificationList.clear();
    for (var element in qualificationList) {
      allQualificationList.add(element.name ?? '');
    }
    print("allQualificationList:- $allQualificationList");
  }

  void allReligion() {
    allReligionList.clear();
    for (var element in religionList) {
      allReligionList.add(element.name ?? '');
    }
    print("allReligionList:- $allReligionList");
  }

  Future<void> callAllCategory() async {
    Map<String, dynamic> jsonData = {};
    EasyLoading.show();
    updateLoading(true);

    await apiProvider.callCategoryListApi(jsonData).then((response) {
      EasyLoading.dismiss();
      updateLoading(false);
      if ((response.success ?? false)) {
        allCategoryModel = response;
        tagsList = response.data?.tagsList ?? [];
        genderList = response.data?.genderList ?? [];
        colorList = response.data?.colorList ?? [];
        maritalList = response.data?.maritalList ?? [];
        lookingforList = response.data?.lookingforList ?? [];
        religionList = response.data?.religionList ?? [];
        qualificationList = response.data?.qualificationList ?? [];
        professionList = response.data?.professionList ?? [];
        allProfileTypeList();
        allGender();
        allColor();
        allMarital();
        allLooking();
        allReligion();
        allQualification();
        allProfession();
        notifyListeners();
        //
      } else {
        updateLoading(false);
        log('Something Went Wrong...');
      }
    }).onError((error, stackTrace) {
      EasyLoading.dismiss();
      updateLoading(false);
    });
  }

  void clearAppliedFilter() {
    ageRangeValues = const RangeValues(18.0, 70);
    heightRangeValues = const RangeValues(0.0, 300);
    locationController.text = "";
    selectedLookingID = null;
    selectedQualificationId = null;
    selectedMaritalId = null;
    selectedReligionId = null;
    qualificationController.text = "";
    selectLooking.text = "";
    qualificationController.text = "";
    maritalController.text = "";
    religionController.text = "";

    notifyListeners();
  }

  Future<void> getUsersList() async {
    double? parsedLatitude =
        latitude != null ? double.tryParse(latitude!) : null;
    double? parsedLongitude =
        longitude != null ? double.tryParse(longitude!) : null;
    Map<String, dynamic> jsonData = {
      "age": {
        "from": ageRangeValues.start.toInt(),
        "to": ageRangeValues.end.toInt()
      },
      "height": {
        "from": heightRangeValues.start.toStringAsFixed(2),
        "to": heightRangeValues.end.toStringAsFixed(2)
      },
      "lookingFor": selectedLookingID,
      "maritalStatus": selectedMaritalId,
      "religion": selectedReligionId,
      "qualification": selectedQualificationId,
      "lat": parsedLatitude,
      "long": parsedLongitude,
      "filter": true
    };
    // jsonData.removeWhere((key, value) => value == null);

    log('jsonData:------> $jsonData');
    showLoader(navigator.currentContext!);
    await apiProvider.callFilterApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        usersListModel = response;
        log("Response Data: =========== ${response.data?.toJson().toString() ?? "No data"}");
        Navigator.pop(navigator.currentContext!, response);
      } else {
        Navigator.pop(navigator.currentContext!);
        log('Error Message: ${response.message ?? "No message"}');
      }
    }).catchError((error) {
      Navigator.pop(navigator.currentContext!);
      log('Error: $error');
    });
  }

  void updateLoading(bool val) {
    isLoading = val;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }
}
