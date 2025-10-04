// ignore_for_file: constant_identifier_names
import 'dart:convert';
import 'dart:developer';

import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/main.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

FCMToken fcmToken = FCMToken();

class FCMToken extends ChangeNotifier {
  Future<void> sendNotification({
    String? cancel,
    String? fcmToken,
    String? agoraToken,
    String? selfToken,
    String? callType,
  }) async {
    log('SEND NOTIFICATION HIT');
    Map<String, String>? headers = {
      "Content-Type": "application/json",
      'Authorization':
          "key=AAAAdcTeMuw:APA91bHDpRCcPQEUTY0LD-y6vmfv3uYy2GAF3zeGDuIVECgKoK2oSrRkFa2mibONkred5C-XfEDLNsMVUdTraSRX94BBGg2UmlXugOFrSy9i8o9qANvURs_7uT2BbGlWIdIU4DE7-dQ-"
    };
    final response =
        await http.post(Uri.parse('https://fcm.googleapis.com/fcm/send'),
            headers: headers,
            body: json.encode({
              "to": fcmToken,
              "notification": {
                "title": sp?.getString(LocalConfig.fullName),
                "body": callType == "Video" ? 'Video Call...' : "Voice Call...",
                "mutable_content": true,
                "sound": "Tri-tone"
              },
              "data": {
                "action": cancel,
                "type": 'Call',
                "click_action": "FLUTTER_NOTIFICATION_CLICK",
                "image":
                    "${ApiConfig.imageUrl}${sp?.getString(LocalConfig.userProfile)}",
                "agoraToken": agoraToken,
                "title": sp?.getString(LocalConfig.fullName),
                "body": callType == "Video" ? 'Video Call...' : "Voice Call...",
                "callerToken": selfToken,
                "callType": callType,
              },
            }));

    if (response.statusCode == 200) {
      log("NOTIFICATION SEND SUCCESS");
    } else {
      log(response.reasonPhrase ?? "");
    }
  }
}
