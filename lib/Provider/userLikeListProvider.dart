import 'dart:developer';
import 'package:cherlish/main.dart';
import 'package:flutter/cupertino.dart';
import '../Response Model/UserLikeListModel.dart';

class UserLikeListProvider extends ChangeNotifier {
  UserLikeListModel? userLikeListData;
  List<Docs> matchedUsers =[];
  List<Docs> likedYouUsers =[];
  List<Docs> docs =[];

  bool isLoading = false;
  Future<void> userLikeListingApi(context, {required String type}) async {
    Map<String, dynamic> jsonData = {};
    isLoading = true;
    notifyListeners();
    await apiProvider.callUserLikeListApi(jsonData,type).then((response) {
      // Navigator.pop(context);
      if (response.success == true) {
        isLoading = false;
        notifyListeners();
        userLikeListData = response;
        likedYouUsers.clear();
        matchedUsers.clear();
        if(userLikeListData!.data!.docs!.isNotEmpty){
          if(type == 'like'){

            likedYouUsers.addAll(userLikeListData!.data!.docs ?? []);
          }if(type == 'match'){

            matchedUsers.addAll(userLikeListData!.data!.docs ?? []);
          }
        }
        log('matcheduser length :- ${matchedUsers.toString()}');
        log('likedYouUsers length :- ${likedYouUsers.toString()}');
        docs = response.data?.docs ?? [];
     notifyListeners();
      } else {
        isLoading = false;
        notifyListeners();
        log('Something Went Wrong...');
      }
    });
  }
}