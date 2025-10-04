import 'package:cherlish/Netowork%20Service/api_provider.dart';
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/Provider/FilterProvider.dart';
import 'package:cherlish/Response%20Model/GuestUserModel.dart';
import 'package:cherlish/Response%20Model/UsersListModel.dart';
import 'package:cherlish/function/location.dart';
import 'package:cherlish/main.dart';
import 'package:cherlish/view/Home/Tinder%20Widget/drag.dart';
import 'package:cherlish/widget/bottom_nav.dart';
import 'package:cherlish/widget/loader.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../../Response Model/SubmitAnswerModel.dart';
import '../Tinder Widget/swipe_card.dart';

class DataController extends ChangeNotifier {
  List<SwipeItem> swipeItems = <SwipeItem>[];
  GuestUserListModel? guestUserListModel;
  UsersListModel? usersListModel;
  SubmitAnswerModel? submitAnswerModel;

  MatchEngine matchEngine = MatchEngine();
  bool isLoading = true;
  var selectedAnswer = 0;
  
  void addGuestDataToSwipeCard() {
    swipeItems = [];
    for (int i = 0; i < (guestUserListModel?.data?.data?.length ?? 0); i++) {
      swipeItems.add(
        SwipeItem(
          content: guestUserListModel?.data?.data?[i],
          onSlideUpdate: (SlideRegion? region) async {},
        ),
      );
    }
    matchEngine = MatchEngine(
      swipeItems: swipeItems,
      questions: ["1", "2", "3"],
    );
    updateLoader(false);
  }

  void addToDataToSwapCards() {
    swipeItems = [];
    for (int i = 0; i < (usersListModel?.data?.docs?.length ?? 0); i++) {
      sp?.putInt(LocalConfig.swipeCount, usersListModel?.data?.limit);

      swipeItems.add(
        SwipeItem(
          content: usersListModel?.data?.docs?[i],
          onSlideUpdate: (SlideRegion? region) async {},
        ),
      );
    }

    matchEngine = MatchEngine(
      swipeItems: swipeItems,
      questions: ["1", "2", "3"],
    );

    notifyListeners();
    updateLoader(false);
  }

  Future<void> callGuestUserApi(BuildContext context) async {
    Map<String, dynamic> jsonData = {};
    updateLoader(true);
    // showLoader(navigator.currentContext!);
    await apiProvider
        .callGuestUserApi(
            jsonData,
            Provider.of<MapController>(context, listen: false).lat.toString(),
            Provider.of<MapController>(context, listen: false).long.toString())
        .then((response) {
      if ((response.success ?? false)) {
        guestUserListModel = response;
        addGuestDataToSwipeCard();
      } else {
        updateLoader(false);
      }
    }).onError((error, stackTrace) {
      updateLoader(false);
    });
  }

  Future<void> calluserListingApi(BuildContext context) async {
    updateLoader(true);
    ApiProvider apiProvider = Provider.of<ApiProvider>(context, listen: false);
    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    double? parsedLatitude = filterProvider.latitude != null
        ? double.tryParse(filterProvider.latitude!)
        : null;
    double? parsedLongitude = filterProvider.longitude != null
        ? double.tryParse(filterProvider.longitude!)
        : null;
    Map<String, dynamic> jsonData = {
      "age": {
        "from": filterProvider.ageRangeValues.start.toInt(),
        "to": filterProvider.ageRangeValues.end.toInt()
      },
      "height": {
        "from": filterProvider.heightRangeValues.start.toStringAsFixed(2),
        "to": filterProvider.heightRangeValues.end.toStringAsFixed(2)
      },
      "lookingFor": filterProvider.selectedLookingID,
      "maritalStatus": filterProvider.selectedMaritalId,
      "religion": filterProvider.selectedReligionId,
      "qualification": filterProvider.selectedQualificationId,
      "lat": parsedLatitude,
      "long": parsedLongitude,
      "filter": filterProvider.isFilterApplied
    };
    //

    var response = await apiProvider.callUserListingApi(jsonData);
    if ((response.success ?? false)) {
      usersListModel = response;
      addToDataToSwapCards();
    } else {
      updateLoader(false);
    }
  }

  Future<void> submitAnswer(BuildContext context) async {
    Map<String, dynamic> jsonData = {};
    showLoader(context);
    await apiProvider
        .callSubmitAnswerApi(
            context.read<MatchEngine>().questionAnswerList.firstOrNull)
        .then((response) {
      if (response.success == true) {
        submitAnswerModel = response;
        context.read<MatchEngine>().questionAnswerList.clear();
        matchEngine.count = 0;
         apiProvider.callSwipeCountReset(jsonData);
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const BottomBarScreen(),
            ),
            (route) => false);
      } else {
        Fluttertoast.showToast(msg: response.message ?? "");
      }
    });
  }

  void updateFilterResponseData(UsersListModel? filterResponse) {
    usersListModel = filterResponse;

    addToDataToSwapCards();
    updateLoader(false);
  }

  void updateLoader(bool val) {
    isLoading = val;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }
}
