import 'dart:convert';
import 'dart:developer';

import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/Response%20Model/AllCategoryModel.dart';
import 'package:cherlish/Response%20Model/AuthModel/LookingForDataModel.dart';
import 'package:cherlish/Response%20Model/AuthModel/UploadNativeLanguageModel.dart';
import 'package:cherlish/Response%20Model/AuthModel/YourBasicDetailsModel.dart';
import 'package:cherlish/Response%20Model/ChangePasswordModel.dart';
import 'package:cherlish/Response%20Model/CreateLikeModel.dart';
import 'package:cherlish/Response%20Model/DeleteAccountModel.dart';
import 'package:cherlish/Response%20Model/ForgotPasswordModel.dart';
import 'package:cherlish/Response%20Model/ForgotVerifyOtpModel.dart';
import 'package:cherlish/Response%20Model/GenderModel.dart';
import 'package:cherlish/Response%20Model/GetOwnProfileModel.dart';
import 'package:cherlish/Response%20Model/GuestUserModel.dart';
import 'package:cherlish/Response%20Model/LikeListModel.dart';
import 'package:cherlish/Response%20Model/LikedUserDetailsModel.dart';
import 'package:cherlish/Response%20Model/LoginModel.dart';
import 'package:cherlish/Response%20Model/LookingForModel.dart';
import 'package:cherlish/Response%20Model/NativeLanguageModel.dart';
import 'package:cherlish/Response%20Model/NearByUserModel.dart';
import 'package:cherlish/Response%20Model/NotificationCountModel.dart';
import 'package:cherlish/Response%20Model/NotificationListModel.dart';
import 'package:cherlish/Response%20Model/OneNotificationReadModel.dart';
import 'package:cherlish/Response%20Model/PermissionsModel.dart';
import 'package:cherlish/Response%20Model/ProfessionModel.dart';
import 'package:cherlish/Response%20Model/ProfileTagModel.dart';
import 'package:cherlish/Response%20Model/QualificationModel.dart';
import 'package:cherlish/Response%20Model/QuestionListModel.dart';
import 'package:cherlish/Response%20Model/RandomQuestionModel.dart';
import 'package:cherlish/Response%20Model/ResetPasswordModel.dart';
import 'package:cherlish/Response%20Model/SetPasswordModel.dart';
import 'package:cherlish/Response%20Model/SkinColorModel.dart';
import 'package:cherlish/Response%20Model/SubmitAnswerModel.dart';
import 'package:cherlish/Response%20Model/TransactionModel.dart';
import 'package:cherlish/Response%20Model/UnLikeUserModel.dart';
import 'package:cherlish/Response%20Model/UpdateLocationModel.dart';
import 'package:cherlish/Response%20Model/UpdateProfileModel.dart';
import 'package:cherlish/Response%20Model/UserDetailsListModel.dart';
import 'package:cherlish/Response%20Model/UserFilesModel.dart';
import 'package:cherlish/Response%20Model/UsersListModel.dart';
import 'package:cherlish/Response%20Model/VerifyOtpSignUpModel.dart';
import 'package:cherlish/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../Response Model/AllNotificationDeleteModel.dart';
import '../Response Model/ApplyCouponModel.dart';
import '../Response Model/AuthModel/IntersetsSendModel.dart';
import '../Response Model/BannerModel.dart';
import '../Response Model/BlockUserModel.dart';
import '../Response Model/CMSModel/TermsConditionsModel.dart';
import '../Response Model/ClearChatModel.dart';
import '../Response Model/CouponsListModel.dart';
import '../Response Model/CreatePaymentModel.dart';
import '../Response Model/GuestUserDetailModel.dart';
import '../Response Model/InterestModel.dart';
import '../Response Model/InterestUploadModel.dart';
import '../Response Model/LogoutModel.dart';
import '../Response Model/MaritalModel.dart';
import '../Response Model/NotificationAllReadModel.dart';
import '../Response Model/PopUpdateLocationModel.dart';
import '../Response Model/ProfilePicUploadModel.dart';
import '../Response Model/ReligionModel.dart';
import '../Response Model/ReportUserModel.dart';
import '../Response Model/SignUpModel.dart';
import '../Response Model/SubscriptionModel.dart';
import '../Response Model/SubscriptionsDetailModel.dart';
import '../Response Model/SwipeCountResetModel.dart';
import '../Response Model/UserLikeListModel.dart';
import 'api_services.dart';
import 'apis.dart';

class ApiProvider extends ChangeNotifier {
  final ApiServices apiServices = ApiServices();

  SignUpModel? signUpData;

  VerifyOtpSignUpModel? verifyOtpSignUpData;
  SetPasswordModel? setPasswordData;
  YourBasicDetailsModel? yourBasicDetailsData;
  UserFilesModel? userFilesData;
  SubscriptionResponseModel? subscriptionData;
  TransactionModel? transactionData;
  LoginModel? loginData;
  LogoutModel? logoutData;
  ForgotPasswordModel? forgotPasswordData;
  ForgotVerifyOtpModel? forgotVerifyOtpData;
  ResetPasswordModel? resetPasswordData;
  ChangePasswordModel? changePasswordData;
  DeleteAccountModel? deleteAccountData;
  GetOwnProfileModel? getOwnProfileData;
  UsersListModel? usersListData;
  ProfileTagModel? profileTagData;
  TermsConditionsModel? termsConditionsData;
  GenderModel? genderData;
  LookingForModel? lookingForData;
  InterestModel? interestData;
  InterestUploadModel? interestUploadData;
  NativeLanguageModel? nativeLanguageData;
  UserDetailListModel? userDetailListData;
  LikeUserDetailModel? likeUserDetailData;
  NotificationListModel? notificationListData;
  NotificationAllReadModel? notificationAllReadData;
  UnLikeUserModel? unLikeUserData;
  QuestionListModel? questionListData;
  SubmitAnswerModel? submitAnswerData;
  CreateLikeModel? createLikeData;
  LikeListModel? likeListData;
  LookingForDataModel? lookingForDataData;
  IntersetsSendModel? intersetsSendData;
  UploadNativeLanguageModel? uploadNativeLanguageData;
  SkinColorModel? skinColorData;
  UpdateLocationModel? updateLocationData;
  PopUpdateLocationModel? popUpdateLocationData;
  UpdateProfileModel? updateProfileData;
  PermissionsPreferencesModel? permissionsPreferencesData;
  ProfilePicUploadModel? profilePicUploadData;
  MaritalModel? maritalModelData;
  ReligionModel? religionModelData;
  QualificationModel? qualificationModelData;
  ProfessionModel? professionModelData;
  AllCategoryModel? allCategoryModelData;
  bool loading = false;
  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 21.Guest User Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  GuestUserListModel? guestUserListData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 31 Question Random Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  RandomQuestionModel? randomQuestionData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 33 createPaymentIntent Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  CreatePaymentModel? createPaymentData;
  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 49 user Like List Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  UserLikeListModel? userLikeListData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 50  Clear Chat  Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  ClearChatModel? clearChatData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 51 Chat Report User  Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  ReportUserModel? reportUserData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 52 Chat Report User  Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  BlockUserModel? blockUserData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 53. GuestUserDetailApi ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  GuestUserDetailModel? guestUserDetailData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 54.CouponsListApi Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  CouponsListModel? couponsListData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 55. SubscriptionsDetailApi Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  SubscriptionsDetailModel? subscriptionsDetailData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 55. Apply Coupon Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  ApplyCouponModel? applyCouponData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 56. Banner Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  BannerModel? bannerModelData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 57. Notification Delete all Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  AllNotificationDeleteModel? allNotificationDeleteData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 57. Notification One Read Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  OneNotificationReadModel? oneNotificationReadData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 57. Near By  Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  NearByUserModel? nearByUserData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 57. NotificationCount  Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  NotificationCountModel? notificationCountData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 57. NotificationCount  Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  SwipeCountResetModel? swipeCountResetData;

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 24. About Us Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<TermsConditionsModel> callAboutUsApi(
      Map<String, dynamic> jsonData) async {
    TermsConditionsModel termsConditionsModel = TermsConditionsModel();

    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.aboutUs);

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        termsConditionsModel = TermsConditionsModel.fromJson(decodedData);
        termsConditionsData = termsConditionsModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }

    return termsConditionsModel;
  }

  Future<ApplyCouponModel> callApplyCouponApi(
    Map<String, dynamic> jsonData,
  ) async {
    ApplyCouponModel applyCouponModel = ApplyCouponModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.applyCoupon, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        applyCouponModel = ApplyCouponModel.fromJson(decodedData);
        applyCouponData = applyCouponModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return applyCouponModel;
  }

  Future<BannerModel> callBannerApi(
    Map<String, dynamic> jsonData,
  ) async {
    BannerModel bannerModel = BannerModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.bannerUrl);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        bannerModel = BannerModel.fromJson(decodedData);
        bannerModelData = bannerModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }

    return bannerModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 41.Category List Url Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<AllCategoryModel> callCategoryListApi(
      Map<String, dynamic> jsonData) async {
    AllCategoryModel allCategoryModel = AllCategoryModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.allCategoryListUrl);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        allCategoryModel = AllCategoryModel.fromJson(decodedData);
        allCategoryModelData = allCategoryModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return allCategoryModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 17.Change Password Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<ChangePasswordModel> callChangePasswordApi(
      Map<String, dynamic> jsonData) async {
    ChangePasswordModel changePasswordModel = ChangePasswordModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.changePassword, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        changePasswordModel = ChangePasswordModel.fromJson(decodedData);
        changePasswordData = changePasswordModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return changePasswordModel;
  }

  Future<BlockUserModel> callChatBlockUserApi(
      Map<String, dynamic> jsonData) async {
    BlockUserModel blockUserModel = BlockUserModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.chatBlockUser, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        blockUserModel = BlockUserModel.fromJson(decodedData);
        blockUserData = blockUserModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return blockUserModel;
  }

  Future<ReportUserModel> callChatReportApi(
      Map<String, dynamic> jsonData) async {
    ReportUserModel reportUserModel = ReportUserModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.chatReportUser, jsonData: jsonData);

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        reportUserModel = ReportUserModel.fromJson(decodedData);
        reportUserData = reportUserModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return reportUserModel;
  }

  Future<ClearChatModel> callClearChatApi(Map<String, dynamic> jsonData) async {
    ClearChatModel clearChatModel = ClearChatModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.clearChat, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        clearChatModel = ClearChatModel.fromJson(decodedData);
        clearChatData = clearChatModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return clearChatModel;
  }

  Future<CouponsListModel> callCouponsListApi(
      Map<String, dynamic> jsonData) async {
    CouponsListModel couponsListModel = CouponsListModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.couponList);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        couponsListModel = CouponsListModel.fromJson(decodedData);
        couponsListData = couponsListModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return couponsListModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 34 Create Like Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<CreateLikeModel> callCreateLikeApi(
    Map<String, dynamic> jsonData,
  ) async {
    CreateLikeModel createLikeModel = CreateLikeModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.likeCreate, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        createLikeModel = CreateLikeModel.fromJson(decodedData);
        createLikeData = createLikeModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return createLikeModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 18.Delete Account Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<DeleteAccountModel> callDeleteAccountApi(
      Map<String, dynamic> jsonData) async {
    DeleteAccountModel deleteAccountModel = DeleteAccountModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.accountDelete, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        deleteAccountModel = DeleteAccountModel.fromJson(decodedData);
        deleteAccountData = deleteAccountModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return deleteAccountModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 48. Filter Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<UsersListModel> callFilterApi(Map<String, dynamic> jsonData) async {
    UsersListModel usersListModel = UsersListModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.usersList, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        usersListModel = UsersListModel.fromJson(decodedData);
        usersListData = usersListModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return usersListModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 14.Forgot Password Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<ForgotPasswordModel> callForgotPasswordApi(
      Map<String, dynamic> jsonData) async {
    ForgotPasswordModel forgotPasswordModel = ForgotPasswordModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.forgotPassword, jsonData: jsonData);

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        forgotPasswordModel = ForgotPasswordModel.fromJson(decodedData);
        forgotPasswordData = forgotPasswordModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return forgotPasswordModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 15. Verify Otp Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<ForgotVerifyOtpModel> callForgotVerifyOtpApi(
      Map<String, dynamic> jsonData) async {
    ForgotVerifyOtpModel forgotVerifyOtpModel = ForgotVerifyOtpModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.forgotVerifyOtp, jsonData: jsonData);

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        forgotVerifyOtpModel = ForgotVerifyOtpModel.fromJson(decodedData);
        forgotVerifyOtpData = forgotVerifyOtpModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return forgotVerifyOtpModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 26. Gender Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<GenderModel> callGenderApi(Map<String, dynamic> jsonData) async {
    GenderModel genderModel = GenderModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.gender);

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        genderModel = GenderModel.fromJson(decodedData);
        genderData = genderModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return genderModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 19.Get User own profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<GetOwnProfileModel> callGetOwnProfileApi(
      Map<String, dynamic> jsonData) async {
    GetOwnProfileModel getOwnProfileModel = GetOwnProfileModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.getOwnProfile);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        getOwnProfileModel = GetOwnProfileModel.fromJson(decodedData);
        getOwnProfileData = getOwnProfileModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return getOwnProfileModel;
  }

  Future<GuestUserListModel> callGuestUserApi(
      Map<String, dynamic> jsonData, String latitude, String longitude) async {
    GuestUserListModel guestUserListModel = GuestUserListModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url:
              "${ApiConfig.guestUserList}latitude=$latitude&longitude=$longitude");
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        guestUserListModel = GuestUserListModel.fromJson(decodedData);
        guestUserListData = guestUserListModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return guestUserListModel;
  }

  Future<GuestUserDetailModel> callGuestUserDetailApi(
      Map<String, dynamic> jsonData,
      {required String userId,
      required String latitude,
      required String longitude}) async {
    GuestUserDetailModel guestUserDetailModel = GuestUserDetailModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url:
              "${ApiConfig.guestUserDetails}$userId?latitude=$latitude&longitude=$longitude");
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        guestUserDetailModel = GuestUserDetailModel.fromJson(decodedData);
        guestUserDetailData = guestUserDetailModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return guestUserDetailModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 27. Looking For Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<InterestModel> callInterestApi(Map<String, dynamic> jsonData) async {
    InterestModel interestModel = InterestModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.interest);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        interestModel = InterestModel.fromJson(decodedData);
        interestData = interestModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return interestModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 8. Interest Upload Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<InterestUploadModel> callInterestUploadApi(dynamic jsonData) async {
    InterestUploadModel interestUploadModel = InterestUploadModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.setUpdateProfile, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        interestUploadModel = InterestUploadModel.fromJson(decodedData);
        interestUploadData = interestUploadModel;
        notifyListeners();
      }
    } catch (e) {
      log("getting error ${e.toString()}");
    }
    return interestUploadModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 7. Update Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<IntersetsSendModel> callIntersetsSendApi(dynamic jsonData) async {
    IntersetsSendModel intersetsSendModel = IntersetsSendModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.setUpdateProfile, jsonData: jsonData);
      log(response?.body ?? "");

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        intersetsSendModel = IntersetsSendModel.fromJson(decodedData);
        intersetsSendData = intersetsSendModel;
        notifyListeners();
      }
    } catch (e) {
      log("getting error ${e.toString()}");
    }
    return intersetsSendModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 35 Create Like Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<LikeListModel> callLikeListApi(Map<String, dynamic> jsonData,
      {required int currentPage}) async {
    LikeListModel likeListModel = LikeListModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url: "${ApiConfig.likeList}$currentPage");
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        likeListModel = LikeListModel.fromJson(decodedData);
        likeListData = likeListModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return likeListModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 44. Like User Detail For Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<LikeUserDetailModel> callLikeUserDetailsApi(
      Map<String, dynamic> jsonData, String id) async {
    LikeUserDetailModel likeUserDetailModel = LikeUserDetailModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url: "${ApiConfig.userGetProfileDetails}$id");

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        likeUserDetailModel = LikeUserDetailModel.fromJson(decodedData);
        likeUserDetailData = likeUserDetailModel;

        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return likeUserDetailModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 12. Login Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<LoginModel> callLoginApi(Map<String, dynamic> jsonData) async {
    LoginModel loginModel = LoginModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.login, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        loginModel = LoginModel.fromJson(decodedData);
        loginData = loginModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return loginModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 13. Logout Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<LogoutModel> callLogoutApi(Map<String, dynamic> jsonData) async {
    LogoutModel logoutModel = LogoutModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.logout, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        logoutModel = LogoutModel.fromJson(decodedData);
        logoutData = logoutModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return logoutModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 6. Update Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<LookingForDataModel> callLookingForApi(dynamic jsonData) async {
    LookingForDataModel lookingForDataModel = LookingForDataModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.setUpdateProfile, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        lookingForDataModel = LookingForDataModel.fromJson(decodedData);
        lookingForDataData = lookingForDataModel;
        notifyListeners();
      }
    } catch (e) {
      log("getting error ${e.toString()}");
    }
    return lookingForDataModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 28. Looking For Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<NativeLanguageModel> callNativeLanguageApi(
      Map<String, dynamic> jsonData) async {
    NativeLanguageModel nativeLanguageModel = NativeLanguageModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.nativeLanguage);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        nativeLanguageModel = NativeLanguageModel.fromJson(decodedData);
        nativeLanguageData = nativeLanguageModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return nativeLanguageModel;
  }

  Future<NearByUserModel> callNearByNotification(
      Map<String, dynamic> jsonData) async {
    NearByUserModel nearByUserModel = NearByUserModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.notificationNearBy);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        nearByUserModel = NearByUserModel.fromJson(decodedData);
        nearByUserData = nearByUserModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return nearByUserModel;
  } // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 57. Near By  Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<AllNotificationDeleteModel> callNotificationAllDelete(
      Map<String, dynamic> jsonData) async {
    AllNotificationDeleteModel allNotificationDeleteModel =
        AllNotificationDeleteModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.notificationAllDelete);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        allNotificationDeleteModel =
            AllNotificationDeleteModel.fromJson(decodedData);
        allNotificationDeleteData = allNotificationDeleteModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }

    return allNotificationDeleteModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 46. Like User Detail For Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<NotificationAllReadModel> callNotificationAllRead(
      Map<String, dynamic> jsonData) async {
    NotificationAllReadModel notificationAllReadModel =
        NotificationAllReadModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.notificationAllRead);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        notificationAllReadModel =
            NotificationAllReadModel.fromJson(decodedData);
        notificationAllReadData = notificationAllReadModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return notificationAllReadModel;
  }

  Future<NotificationCountModel> callNotificationCount(
      Map<String, dynamic> jsonData) async {
    NotificationCountModel notificationCountModel = NotificationCountModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.notificationCount);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        notificationCountModel = NotificationCountModel.fromJson(decodedData);
        notificationCountData = notificationCountModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return notificationCountModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 45. Like User Detail For Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<NotificationListModel> callNotificationList(
      Map<String, dynamic> jsonData,
      {required int currentPage}) async {
    NotificationListModel notificationListModel = NotificationListModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url: "${ApiConfig.notificationList}$currentPage");
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        notificationListModel = NotificationListModel.fromJson(decodedData);
        notificationListData = notificationListModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return notificationListModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 57. Notification One Delete Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<OneNotificationReadModel> callOneNotificationDelete(
      Map<String, dynamic> jsonData,
      {required String id}) async {
    OneNotificationReadModel oneNotificationReadModel =
        OneNotificationReadModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url: "${ApiConfig.notificationAllDelete}/$id");
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        oneNotificationReadModel =
            OneNotificationReadModel.fromJson(decodedData);
        oneNotificationReadData = oneNotificationReadModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return oneNotificationReadModel;
  }

  Future<OneNotificationReadModel> callOneNotificationRead(
      Map<String, dynamic> jsonData,
      {required String id}) async {
    OneNotificationReadModel oneNotificationReadModel =
        OneNotificationReadModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url: "${ApiConfig.notificationAllRead}/$id");

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        oneNotificationReadModel =
            OneNotificationReadModel.fromJson(decodedData);
        oneNotificationReadData = oneNotificationReadModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return oneNotificationReadModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 47. Update Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<PermissionsPreferencesModel> callPermissionsPreferencesApi(
      dynamic jsonData) async {
    PermissionsPreferencesModel permissionsPreferencesModel =
        PermissionsPreferencesModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.hideUserProfile, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        permissionsPreferencesModel =
            PermissionsPreferencesModel.fromJson(decodedData);
        permissionsPreferencesData = permissionsPreferencesModel;
        notifyListeners();
      }
    } catch (e) {
      log("getting error ${e.toString()}");
    }
    return permissionsPreferencesModel;
  }

// Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 42.Category List Url Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<PopUpdateLocationModel> callPopUpdateLocationApi(
      Map<String, dynamic> jsonData) async {
    PopUpdateLocationModel popUpdateLocationModel = PopUpdateLocationModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.updateLocation, jsonData: jsonData);

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        popUpdateLocationModel = PopUpdateLocationModel.fromJson(decodedData);
        popUpdateLocationData = popUpdateLocationModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return popUpdateLocationModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 25. Privacy Policy Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<TermsConditionsModel> callPrivacyPolicyApi(
      Map<String, dynamic> jsonData) async {
    TermsConditionsModel termsConditionsModel = TermsConditionsModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.privacyPolicy);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        termsConditionsModel = TermsConditionsModel.fromJson(decodedData);
        termsConditionsData = termsConditionsModel;
        notifyListeners();
        termsConditionsModel;
      }
    } catch (e) {
      log(e.toString());
    }
    return termsConditionsModel;
  }

// Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 30 Question List Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<QuestionListModel> callQuestionListApi(
    Map<String, dynamic> jsonData,
  ) async {
    QuestionListModel questionListModel = QuestionListModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.questionList);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        questionListModel = QuestionListModel.fromJson(decodedData);
        questionListData = questionListModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return questionListModel;
  }

  Future<RandomQuestionModel> callQuestionRandomApi(
    Map<String, dynamic> jsonData,
  ) async {
    RandomQuestionModel randomQuestionModel = RandomQuestionModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.questionRandom);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        randomQuestionModel = RandomQuestionModel.fromJson(decodedData);
        randomQuestionData = randomQuestionModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return randomQuestionModel;
  }

// Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 16. Reset Password Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<ResetPasswordModel> callResetPasswordApi(
      Map<String, dynamic> jsonData) async {
    ResetPasswordModel resetPasswordModel = ResetPasswordModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.resetPassword, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        resetPasswordModel = ResetPasswordModel.fromJson(decodedData);
        resetPasswordData = resetPasswordModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return resetPasswordModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 4. Update Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<SetPasswordModel> callSetPasswordApi(dynamic jsonData) async {
    SetPasswordModel setPasswordModel = SetPasswordModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.setUpdateProfile, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        setPasswordModel = SetPasswordModel.fromJson(decodedData);
        setPasswordData = setPasswordModel;
        notifyListeners();
      }
    } catch (e) {
      log("getting error ${e.toString()}");
    }
    return setPasswordModel;
  }

  /// Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 1. SignUp Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<SignUpModel> callSignupApi(Map<String, dynamic> jsonData) async {
    SignUpModel signUpModel = SignUpModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.signUp, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        signUpModel = SignUpModel.fromJson(decodedData);
        signUpData = signUpModel;
        notifyListeners();
      } else {}
    } catch (e) {
      log(e.toString());
    }
    return signUpModel;
  }

  Future<LoginModel> callSocialLoginApi(Map<String, dynamic> jsonData) async {
    LoginModel loginModel = LoginModel();
    http.Response? response = await apiServices.callPostApi(
        url: ApiConfig.socialSignUpUrl, jsonData: jsonData);

    var decodedData = jsonDecode(response!.body);
    loginModel = LoginModel.fromJson(decodedData);
    loginData = loginModel;
    notifyListeners();
    return loginModel;
  }

// Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 32 Submit Answer Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<SubmitAnswerModel> callSubmitAnswerApi(
    dynamic jsonData,
  ) async {
    SubmitAnswerModel submitAnswerModel = SubmitAnswerModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.submitAnswer, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        submitAnswerModel = SubmitAnswerModel.fromJson(decodedData);
        submitAnswerData = submitAnswerModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return submitAnswerModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 10. Subscriptions Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<SubscriptionResponseModel> callSubscriptionApi(
      Map<String, dynamic> jsonData) async {
    SubscriptionResponseModel subscriptionResponseModel =
        SubscriptionResponseModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.subscriptions);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        subscriptionResponseModel =
            SubscriptionResponseModel.fromJson(decodedData);
        subscriptionData = subscriptionResponseModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return subscriptionResponseModel;
  }

  Future<SubscriptionsDetailModel> callSubscriptionsDetailApi(
      Map<String, dynamic> jsonData,
      {required String subscriptionsId}) async {
    SubscriptionsDetailModel subscriptionsDetailModel =
        SubscriptionsDetailModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url: "${ApiConfig.subscriptionsDetails}$subscriptionsId");
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        subscriptionsDetailModel =
            SubscriptionsDetailModel.fromJson(decodedData);
        subscriptionsDetailData = subscriptionsDetailModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return subscriptionsDetailModel;
  }

  Future<SwipeCountResetModel> callSwipeCountReset(
      Map<String, dynamic> jsonData) async {
    SwipeCountResetModel swipeCountResetModel = SwipeCountResetModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.swipeCountReset, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        swipeCountResetModel = SwipeCountResetModel.fromJson(decodedData);
        swipeCountResetData = swipeCountResetModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return swipeCountResetModel;
  }

// Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 23. TermsConditions Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<TermsConditionsModel> callTermsConditionsApi(
      Map<String, dynamic> jsonData) async {
    TermsConditionsModel termsConditionsModel = TermsConditionsModel();
    try {
      http.Response? response =
          await apiServices.callGetApi(url: ApiConfig.termsConditions);

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        termsConditionsModel = TermsConditionsModel.fromJson(decodedData);
        termsConditionsData = termsConditionsModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }

    return termsConditionsModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 11. Transactions Create Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<TransactionModel> callTransactionsCreateApi(
      Map<String, dynamic> jsonData) async {
    TransactionModel transactionModel = TransactionModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.transactionsCreate, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        transactionModel = TransactionModel.fromJson(decodedData);
        transactionData = transactionModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return transactionModel;
  }

// Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 37. Skin Color Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<UpdateLocationModel> callUpdateLocationApi(
      Map<String, dynamic> jsonData) async {
    UpdateLocationModel updateLocationModel = UpdateLocationModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.updateLocation, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        updateLocationModel = UpdateLocationModel.fromJson(decodedData);
        updateLocationData = updateLocationModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return updateLocationModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 38. Update Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<UpdateProfileModel> callUpdateProfileApi(dynamic jsonData) async {
    UpdateProfileModel updateProfileModel = UpdateProfileModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.setUpdateProfile, jsonData: jsonData);

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        updateProfileModel = UpdateProfileModel.fromJson(decodedData);
        updateProfileData = updateProfileModel;
        notifyListeners();
      }
    } catch (e) {
      log("getting error ${e.toString()}");
    }
    return updateProfileModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 3. Update Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<UploadNativeLanguageModel> callUploadNativeLanguageApi(
      dynamic jsonData) async {
    UploadNativeLanguageModel uploadNativeLanguageModel =
        UploadNativeLanguageModel();

    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.setUpdateProfile, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        uploadNativeLanguageModel =
            UploadNativeLanguageModel.fromJson(decodedData);
        uploadNativeLanguageData = uploadNativeLanguageModel;
        notifyListeners();
      }
    } catch (e) {
      log("getting error ${e.toString()}");
    }

    return uploadNativeLanguageModel;
  }
  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 29. Looking For Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<UserDetailListModel> callUserDetailsApi(
      Map<String, dynamic> jsonData, String id) async {
    UserDetailListModel userDetailListModel = UserDetailListModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url: "${ApiConfig.userGetProfileDetails}$id");
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        userDetailListModel = UserDetailListModel.fromJson(decodedData);
        userDetailListData = userDetailListModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return userDetailListModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 9. User Files Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<UserFilesModel> callUserFilesApi(Map<String, dynamic> jsonData) async {
    UserFilesModel userFilesModel = UserFilesModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.userFiles, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        userFilesModel = UserFilesModel.fromJson(decodedData);
        userFilesData = userFilesModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return userFilesModel;
  }

  Future<UserLikeListModel> callUserLikeListApi(
      Map<String, dynamic> jsonData, String type) async {
    UserLikeListModel userLikeListModel = UserLikeListModel();
    try {
      http.Response? response = await apiServices.callGetApi(
          url: "${ApiConfig.userLikeList}?type=$type");
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        userLikeListModel = UserLikeListModel.fromJson(decodedData);
        userLikeListData = userLikeListModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return userLikeListModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 20.Get User own profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<UsersListModel> callUserListingApi(Map<String, dynamic> jsonData,
      {String? id}) async {
    UsersListModel usersListModel = UsersListModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url:
              '${ApiConfig.usersList}?share_id=${sp?.getString(LocalConfig.dynamicProfileId) ?? ''}',
          jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        usersListModel = UsersListModel.fromJson(decodedData);
        usersListData = usersListModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return usersListModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 39. User Files Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<ProfilePicUploadModel> callUserProfilePicApi(
      Map<String, dynamic> jsonData) async {
    ProfilePicUploadModel profilePicUploadModel = ProfilePicUploadModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.userFiles, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        profilePicUploadModel = ProfilePicUploadModel.fromJson(decodedData);
        profilePicUploadData = profilePicUploadModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return profilePicUploadModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 43. Remove UnLike Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<UnLikeUserModel> callUserUnLikeApi(
      Map<String, dynamic> jsonData, String id) async {
    UnLikeUserModel unLikeUserModel = UnLikeUserModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: "${ApiConfig.removeLiked}$id", jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        unLikeUserModel = UnLikeUserModel.fromJson(decodedData);
        unLikeUserData = unLikeUserModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return unLikeUserModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 2. Verify Otp Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<VerifyOtpSignUpModel> callVerifySignupOtpApi(
      Map<String, dynamic> jsonData) async {
    VerifyOtpSignUpModel verifyOtpSignUpModel = VerifyOtpSignUpModel();

    try {
      http.Response? response = await apiServices.callPostApi(
        url: ApiConfig.verifySingUpOtp,
        jsonData: jsonData,
      );

      if (response != null) {
        var decodedData = jsonDecode(response.body);
        verifyOtpSignUpModel = VerifyOtpSignUpModel.fromJson(decodedData);
        verifyOtpSignUpData = verifyOtpSignUpModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }

    return verifyOtpSignUpModel;
  }

  // Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ 5. Update Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<YourBasicDetailsModel> callYourBasicDetailsApi(
      dynamic jsonData) async {
    YourBasicDetailsModel yourBasicDetailsModel = YourBasicDetailsModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.setUpdateProfile, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        yourBasicDetailsModel = YourBasicDetailsModel.fromJson(decodedData);
        yourBasicDetailsData = yourBasicDetailsModel;
        notifyListeners();
      }
    } catch (e) {
      log("getting error ${e.toString()}");
    }
    return yourBasicDetailsModel;
  }

  Future<bool> checkInternet() async {
    try {
      final response = await http.get(Uri.parse("https://www.google.com"));

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  Future<CreatePaymentModel> createPaymentApi(dynamic jsonData) async {
    CreatePaymentModel createPaymentModel = CreatePaymentModel();
    try {
      http.Response? response = await apiServices.callPostApi(
          url: ApiConfig.createPaymentIntent, jsonData: jsonData);
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        createPaymentModel = CreatePaymentModel.fromJson(decodedData);
        createPaymentData = createPaymentModel;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return createPaymentModel;
  }

  Future<Map<String, dynamic>> generateAgoraToken(
      {required String userId}) async {
    log('Userid:- $userId');
    Map<String, dynamic> tokenModel = {};
    try {
      http.Response? response = await apiServices.callPostApi(
          url: "${ApiConfig.tokenGenerateUrl}$userId", jsonData: {});
      if (response != null) {
        var decodedData = jsonDecode(response.body);
        tokenModel = Map<String, dynamic>.from(decodedData);
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
    }
    return tokenModel;
  }
}
