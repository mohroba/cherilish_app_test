import 'dart:async';
import 'dart:convert';

import 'package:cherlish/main.dart';
import 'package:cherlish/view/Auth/util/common_web_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:http/http.dart' as http;

class AuthReposity {
  static Future<LoginResult?> facebookLoginFun() async {
    LoginResult? result;
    result = await FacebookAuth.instance.login();

    print("result is >>> ${result.message}");

    // by default we request the email and the public profile

    if (result.status == LoginStatus.success) {
      final AccessToken accessToken = result.accessToken!;
    } else {
      print(result.status);
      print(result.message);
    }
    return result;
  }

  static Future<Token> getToken(String appId, String appSecret) async {
    Map body = {};
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack,
    //     overlays: [SystemUiOverlay.bottom]);
    // Stream<String> onCode = await _server();

    // String url =
    //     "https://api.instagram.com/oauth/authorize?client_id=$appId&redirect_uri=https://cherlish-c34a7.firebaseapp.com/__/auth/handler&response_type=code";
    await Navigator.push(
        navigator.currentState!.context,
        MaterialPageRoute(
            builder: (_) => CommonWebView(
                  url: "https://cherlish-c34a7.firebaseapp.com/__/auth/handler",
                  onGetToken: (p0) async {
                    final http.Response response = await http.post(
                        Uri.parse(
                            "https://api.instagram.com/oauth/access_token"),
                        body: {
                          "client_id": appId,
                          "redirect_uri":
                              "https://cherlish-c34a7.firebaseapp.com/__/auth/handler",
                          "client_secret": appSecret,
                          "code": p0,
                          "grant_type": "authorization_code"
                        });

                    Map<String, dynamic> responseBody =
                        jsonDecode(response.body);

                    body = await getUsername(
                        accesstoken: responseBody["access_token"] ?? "",
                        userid: responseBody["user_id"].toString() ?? "");
                    String userName = body['username'] ?? "";
                    if (userName.isNotEmpty) {
                      Navigator.pop(navigator.currentState!.context);
                    }
                  },
                )));
    return Token.fromMap(body);
  }

  static Future<Map<String, dynamic>> getUsername({
    required String accesstoken,
    required String userid,
    List<String>? fields,
  }) async {
    List<String> usernameFields = ['id', 'username'];
    try {
      String scopes = '';
      if (fields != null) {
        scopes = fields.join(',');
      } else {
        scopes = usernameFields.join(',');
      }
      final response = await http.get(
        Uri.parse(
          'https://graph.instagram.com/$userid?fields=$scopes&access_token=$accesstoken',
        ),
      );
      final body = jsonDecode(response.body);
      debugPrint('body of result is: $body');
      return body;
    } catch (e) {
      debugPrint('Error: $e');
      throw Exception(e);
    }
  }
}

class Token {
  String? access;
  String? id;
  String? username;
  String? full_name;
  String? profile_picture;

  Token.fromMap(Map json) {
    access = json['access_token'];
    id = json['id'];
    username = json['username'];
    full_name = json['full_name'];
    profile_picture = json['profile_picture'];
  }
}
