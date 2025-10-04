import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/local_service/local_config.dart';
import '../../Response Model/AllCategoryModel.dart';
import '../../Response Model/GuestUserModel.dart';
import '../../Response Model/UsersListModel.dart';
import '../../function/location.dart';
import '../../main.dart';
import '../../widget/loader.dart';
import '../Response Model/GetOwnProfileModel.dart';
import '../view/Home/Tinder Widget/drag.dart';
import '../view/Home/Tinder Widget/swipe_card.dart';

class HomeProvider extends ChangeNotifier {
  final List<SwipeItem> _swipeItems = <SwipeItem>[];

  MatchEngine matchEngine = MatchEngine();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  final PageController pageController = PageController(initialPage: 0);
  int pageChangeIndex = 0;
  bool changing = false;
  bool likeAnimation = false;
  bool isDataEmpty = false;

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Listing Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  UsersListModel? usersListModel;

  List<Docs> docs = [];
  List<String> media = [];
  bool userDataLoading = false;

  // Todo: Guest User List

  GuestUserListModel? guestUserListModel;

  List<Data1> guestUserData = [];

  List<String> guestUserMedia = [];

  GetOwnProfileModel? getOwnProfileModel;
  // Todo >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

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
  RangeValues ageRangeValues = const RangeValues(10.0, 70);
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
  void allColor() {
    allColorList.clear();
    for (var element in colorList) {
      allColorList.add(element.code ?? '');
    }
    print("allColorList:- $allColorList");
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
    showLoader(navigator.currentContext!);
    await apiProvider.callCategoryListApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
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
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> getUsersList() async {
    double? parsedLatitude =
        latitude != null ? double.tryParse(latitude!) : null;
    double? parsedLongitude =
        longitude != null ? double.tryParse(longitude!) : null;
    Map<String, dynamic> jsonData = {
      "age": {
        "from": ageRangeValues.start.toString(),
        "to": ageRangeValues.end.toString()
      },
      "height": {
        "from": heightRangeValues.start.toString(),
        "to": heightRangeValues.end.toString()
      },
      "lookingFor": selectedLookingID,
      "maritalStatus": selectedMaritalId,
      "religion": selectedReligionId,
      "qualification": selectedQualificationId,
      "lat": parsedLatitude,
      "long": parsedLongitude,
    };
    jsonData.removeWhere((key, value) => value == null);

    log('jsonData:------> $jsonData');
    showLoader(navigator.currentContext!);
    await apiProvider.callFilterApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        usersListModel = response;
        log("Response Data: =========== ${response.data?.toJson().toString() ?? "No data"}");
        Navigator.pop(navigator.currentContext!, response);
      } else {
        log('Error Message: ${response.message ?? "No message"}');
      }
    }).catchError((error) {
      log('Error: $error');
    });
  }

  Future<void> guestUserApi() async {
    Map<String, dynamic> jsonData = {};
    // showLoader(navigator.currentContext!);
    await apiProvider
        .callGuestUserApi(
            jsonData,
            Provider.of<MapController>(navigator.currentContext!, listen: false)
                .lat
                .toString(),
            Provider.of<MapController>(navigator.currentContext!, listen: false)
                .long
                .toString())
        .then((response) {
      // Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        guestUserListModel = response;
        guestUserData = response.data?.data ?? [];
        notifyListeners();
        log('doc length :: ${guestUserData.length}');
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> guestUserOnnIt() async {
    await guestUserApi().then((value) {
      for (int i = 0; i < (guestUserListModel?.data?.data?.length ?? 0); i++) {
        log("guestUserListModel?.data?.docs?[i]${guestUserListModel?.data?.data?[i].id}");
        _swipeItems.add(
          SwipeItem(
            content: guestUserListModel?.data?.data?[i],
            onSlideUpdate: (SlideRegion? region) async {
              log("Region $region");
            },
          ),
        );
        log('Skip Items Count :: ${_swipeItems.length}');
      }
      matchEngine = MatchEngine(
        swipeItems: _swipeItems,
        questions: ["1", "2", "3"],
      );
    });

    notifyListeners();
  }

  void updateNoData(bool val) {
    isDataEmpty = val;
    print("isDataEmpty is >> $isDataEmpty}");
    notifyListeners();
  }

  void updateUserModelData(UsersListModel res) {
    usersListModel = res;
    docs = res.data?.docs ?? [];
    notifyListeners();
  }

  Future<void> userListingApi() async {
    Map<String, dynamic> jsonData = {};
    userDataLoading = true;
    var response = await apiProvider.callUserListingApi(jsonData);
    if (response.success == true) {
      userDataLoading = false;
      usersListModel = response;
      docs = response.data?.docs ?? [];
      notifyListeners();
    } else {
      userDataLoading = false;
      notifyListeners();
      log('Something Went Wrong...');
    }
  }

  // int currentImage = 0;
  void userOnIt() {
    userListingApi().then((value) {
      for (int i = 0; i < (usersListModel?.data?.docs?.length ?? 0); i++) {
        log("usersListModel?.data?.docs?[i]${usersListModel?.data?.docs?[i].id}");
        _swipeItems.add(
          SwipeItem(
            content: usersListModel?.data?.docs?[i],
            onSlideUpdate: (SlideRegion? region) async {
              log("Region $region");
              // setState(() {
              //   currentImage  = 0;
              // });
            },
          ),
        );
      }
      matchEngine = MatchEngine(
        swipeItems: _swipeItems,
        questions: ["1", "2", "3"],
      );
    });
  }

  Future<void> userOwnProfileApi() async {
    Map<String, dynamic> jsonData = {};
    EasyLoading.show();
    await apiProvider.callGetOwnProfileApi(jsonData).then((response) {
      EasyLoading.dismiss();
      if (response.success == true) {
        getOwnProfileModel = response;
        sp?.putBool(
            LocalConfig.isType, response.data?.package?.isPremium ?? false);
        sp?.putString(LocalConfig.planType,
            response.data?.package?.subscription?.slug ?? "");
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    }).onError((error, stackTrace) {
      EasyLoading.dismiss();
    });
  }
}













/*

//  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ User Listing Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  UsersListModel? usersListModel;
  List<Docs> docs = [];
  List<String> media = [];

  bool userDataLoading = false;

  Future<void> userListingApi() async {
    if (!mounted) return;
    Map<String, dynamic> jsonData = {};
    try {
      userDataLoading = true;
      var response = await apiProvider.callUserListingApi(jsonData);
      if (mounted) {
        if (response.success == true) {
          userDataLoading = false;
          usersListModel = response;
          docs = response.data?.docs ?? [];
          setState(() {});
        } else {
          userDataLoading = false;
          setState(() {});
          log('Something Went Wrong...');
        }
      }
    } catch (e) {
      userDataLoading = false;
      setState(() {});
      log('Error: $e');
    }
  }

  // Todo: Guest User List

  GuestUserListModel? guestUserListModel;
  List<Data1> guestUserData = [];
  List<String> guestUserMedia = [];

  Future<void> guestUserApi() async {
    Map<String, dynamic> jsonData = {};
    // showLoader(navigator.currentContext!);
    await apiProvider
        .callGuestUserApi(
            jsonData,
            Provider.of<MapController>(context, listen: false).lat.toString(),
            Provider.of<MapController>(context, listen: false).long.toString())
        .then((response) {
      // Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        guestUserListModel = response;
        guestUserData = response.data?.data ?? [];
        setState(() {});
        log('doc length :: ${guestUserData.length}');
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  // int currentImage = 0;
  userOnIt() {
    userListingApi().then((value) {
      for (int i = 0; i < (usersListModel?.data?.docs?.length ?? 0); i++) {
        log("usersListModel?.data?.docs?[i]${usersListModel?.data?.docs?[i].id}");
        _swipeItems.add(
          SwipeItem(
            content: usersListModel?.data?.docs?[i],
            onSlideUpdate: (SlideRegion? region) async {
              log("Region $region");
              // setState(() {
              //   currentImage  = 0;
              // });
            },
          ),
        );
      }
      _matchEngine = MatchEngine(
        swipeItems: _swipeItems,
        questions: ["1", "2", "3"],
      );
    });
  }

  guestUserOnnIt() async {
    await guestUserApi().then((value) {
      for (int i = 0; i < (guestUserListModel?.data?.data?.length ?? 0); i++) {
        log("guestUserListModel?.data?.docs?[i]${guestUserListModel?.data?.data?[i].id}");
        _swipeItems.add(
          SwipeItem(
            content: guestUserListModel?.data?.data?[i],
            onSlideUpdate: (SlideRegion? region) async {
              log("Region $region");
            },
          ),
        );
        log('Skip Items Count :: ${_swipeItems.length}');
      }
      _matchEngine = MatchEngine(
        swipeItems: _swipeItems,
        questions: ["1", "2", "3"],
      );
    });

    setState(() {});
  }

*/