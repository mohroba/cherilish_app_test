import 'dart:convert';
import 'dart:developer';

import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/main.dart';
import 'package:cherlish/view/Chat/Agora%20Screens/calling_screen.dart';
import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart';

import '../Response Model/BlockUserModel.dart';
import '../Response Model/ChatHistoryModel.dart';
import '../Response Model/ChatListModel.dart';
import '../Response Model/ClearChatModel.dart';
import '../Response Model/ReportUserModel.dart';
import '../view/Chat/Agora Screens/sendNotification.dart';
import '../widget/loader.dart';

class SocketService extends ChangeNotifier {
  Socket? socket;
  List<ChatHistoryModel> chatHistoryModel = [];
  List<ChatListModel> chatListModel = [];
  bool isLoading = true;

  // Todo : clear Chat Api

  ClearChatModel? clearChatModel;

  // Todo :  Report Chat Api

  ReportUserModel? reportUserModel;

  // Todo :  Block Chat Api

  BlockUserModel? blockUserModel;

  Future<void> chatBlockUser(String blockId) async {
    Map<String, dynamic> jsonData = {
      "chatId": blockId,
    };
    showLoader(navigator.currentContext!);
    await apiProvider.callChatBlockUserApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        // reportUserModel = response;
        chatListModel.clear();
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> chatList() async {
    socket?.emitWithAck("chatList", {}, ack: (data) {
      updateLoader(false);
      log("chat List Data ------- >${jsonEncode(data)}");
      if (data["status"] == 200 || data["status"] == 201) {
        chatListModel.clear();
        if (((data["data"]["docs"] ?? []) as List).isNotEmpty) {
          chatListModel = data["data"]["docs"]
              .map<ChatListModel>((item) => ChatListModel.fromJson(item))
              .toList();
        }
        notifyListeners();
      }
    });
  }

  Future<void> chatReport(String reportId, message) async {
    Map<String, dynamic> jsonData = {
      "chatId": reportId,
      "message": message,
    };
    showLoader(navigator.currentContext!);
    await apiProvider.callChatReportApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        // reportUserModel = response;
        chatListModel.clear();
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  Future<void> clearChat(String id) async {
    Map<String, dynamic> jsonData = {"chatId": id, "ids": []};
    showLoader(navigator.currentContext!);
    await apiProvider.callClearChatApi(jsonData).then((response) {
      Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        // clearChatModel = response;
        chatHistoryModel.clear();
        notifyListeners();
      } else {
        log('Something Went Wrong...');
      }
    });
  }

  //Todo : generate agora token

  Future<void> generateToken(
      {required String userID,
      required String callType,
      required String remoteUserImage}) async {
    showLoader(navigator.currentContext!);
    await apiProvider.generateAgoraToken(userId: userID).then((response) async {
      Navigator.pop(navigator.currentContext!);
      if (response['status'] == 200) {
        await FCMToken().sendNotification(
            fcmToken: response['data']['deviceToken'],
            selfToken: sp?.getString(LocalConfig.fcmToken),
            cancel: 'start',
            agoraToken: response['data']['tokenA'],
            callType: callType);

        /// mi device token

// djcKReqHSXbNzSKXIbWA_w:APA91bEKRhYEufQ_1_PrGQWjbJNAYMLrjRNnGpgJoqyb2Ap6riZt3_An22HW-uHPflYAiBAaL8w--y20igl-fOm3bxKJlt0SyjGADdyLtcoEEXxzzNW_KOJL33aEyvXJ6XJ3IEKBCCMA

        /// Realme device token
// dDG34ctQQf-2_Fvmuul_uM:APA91bEafAPBS5HkzirX-LKtrDogeUvgiTsnCOVldzyY7VW5riiEVFNcJF-FfsEXS1fEM2mh8Pn1cq548_ph0l6AuMa_lGfEXif7c_vxld8y3x2fZ_l1LTsO69EAQq8shVQ6o_geBG_S
        print(
            "device token is >> ${response['data']['deviceToken']} and agora token is ${response['data']['tokenA']}");
        final data = await Navigator.of(navigator.currentContext!)
            .push(MaterialPageRoute(
                builder: (_) => CallingScreen(
                      callType: callType,
                      remoteUserToken: response['data']['deviceToken'],
                      sessionId: response['data']['tokenA'],
                      callerImage: sp?.getString(LocalConfig.userProfile),
                      remoteUserImage: remoteUserImage,
                    )));
      }
    });
  }

  Future<void> getChatHistory(String receiverId) async {
    print("recevier id is on get chat history is $receiverId");
    socket?.emitWithAck("chatHistory", {"receiverId": receiverId}, ack: (data) {
      log(jsonEncode(data));
      if (data["status"] == 200 || data["status"] == 201) {
        chatHistoryModel = data["data"]["docs"]
            .map<ChatHistoryModel>((item) => ChatHistoryModel.fromJson(item))
            .toList();
        notifyListeners();
      }
    });
  }

  Future<void> sendMessage(
      String receiverId, String message, String messageType) async {
    print("receiverId id on send messsage $receiverId");
    log('message');
    socket?.emitWithAck("sendMessage", {
      "receiverId": receiverId,
      "message": message,
      "message_type": messageType
    }, ack: (data) {
      log('====> ${data['data']}');
      chatHistoryModel.insert(0, ChatHistoryModel.fromJson(data["data"]));
      notifyListeners();
    });
  }

  Future<void> socketInit() async {
    updateLoader(true);
    final authToken = sp?.getString(LocalConfig.token);
    final String webSocketUrl = '${ApiConfig.chatBaseUrl}?token=$authToken';
    log("Web Url--------->$webSocketUrl");
    socket?.dispose();
    socket =
        io(webSocketUrl, OptionBuilder().setTransports(["websocket"]).build());
    if (socket?.connected == false) {
      socket?.connect();
      log("Web Url--------->$webSocketUrl");
      log("connected");
    }
    socket?.onConnectError((data) {
      updateLoader(false);
    });

    socket?.on("receiveMessage", (data) {
      log("dfsdsd $data");
      chatHistoryModel.insert(0, ChatHistoryModel.fromJson(data["data"]));
      notifyListeners();
      updateLoader(false);
    });

    updateLoader(false);
  }

  void updateLoader(bool value) {
    isLoading = value;
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        notifyListeners();
      },
    );
  }
}
