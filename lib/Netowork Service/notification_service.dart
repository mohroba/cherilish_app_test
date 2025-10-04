import 'dart:convert';
import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/utils/size_gap.dart';
import 'package:cherlish/view/Chat/sender_chat.dart';
import 'package:cherlish/view/Match/Provider/likeProvider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart' as uuid;

import '../main.dart';
import '../utils/app_colors.dart';
import '../utils/app_images.dart';
import '../utils/text_style.dart';
import '../view/Home/Tinder Widget/swipe_card.dart';
import '../view/Match/match_details.dart';
import '../widget/NearByPopUp.dart';
import '../widget/helper.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  log("Handling a background message: ${message.notification?.body ?? ""}");

  PushNotification notification = PushNotification(
    title: message.notification?.title,
    body: message.notification?.body,
  );

  if (message.data["type"] == "near") {
    log("Show Diloug message>>>>>>>>>>>>>>>>>>>>>>${message.toMap()}");
    print("show dialog 1");

    showDialog(
        context: navigator.currentContext!,
        builder: (BuildContext context) {
          print("show near by pop up users 1");
          return NearByDialog(
            titleWidget: Stack(
              alignment: Alignment.centerRight,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: -50,
                  right: -50,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                        padding: const EdgeInsets.all(5),
                        margin: const EdgeInsets.symmetric(
                            horizontal: 5.0, vertical: 5.0),
                        decoration: const BoxDecoration(
                            color: kRedDE,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: kGrayD9, spreadRadius: 2.0)
                            ]),
                        child: const Icon(
                          Icons.close,
                          color: kBlack,
                        )),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 3),
                  decoration: const BoxDecoration(),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(navigator.currentState!.context);
                      String userId = message.data['id'] ?? "";
                      // print("created by user id ${dataList.createdBy?.id ?? ""}");
                      context
                          .read<LikeProvider>()
                          .callLikeUserDetail(userId, context)
                          .then((value) async {
                        Navigator.push(
                          navigator.currentState!.context,
                          MaterialPageRoute(
                            builder: (context) => MatchDetailsScreen(
                              detailsID: userId,
                              whereComeTo: 'nearBy',
                            ),
                          ),
                        );
                      });
                      // Navigator.pop(context);
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) => _hand(
                      //       detailsID: message.data["id"], whereComeTo: 'nearBy',
                      //     ),
                      //   ),
                      // );
                    },
                    child: Row(
                      children: [
                        message.data["userpic"] != null
                            ? CachedNetworkImage(
                                fit: BoxFit.fill,
                                imageUrl:
                                    "${ApiConfig.imageUrl}${message.data["userpic"] ?? ""}",
                                imageBuilder: (context, image) => CircleAvatar(
                                  backgroundImage: NetworkImage(
                                      "${ApiConfig.imageUrl}${message.data["userpic"] ?? ""}"),
                                  radius: 30,
                                ),
                                errorWidget: (context, url, error) => Container(
                                  height: 60,
                                  width: 60,
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: kGrayA7),
                                    image: const DecorationImage(
                                      image: AssetImage(kNoProfile),
                                    ),
                                  ),
                                ),
                                placeholder: (context, url) =>
                                    const CircularProgressIndicator(
                                  color: kRedDE,
                                ),
                              )
                            : Container(
                                height: 60,
                                width: 60,
                                decoration: BoxDecoration(
                                  border: Border.all(color: kGrayA7),
                                  shape: BoxShape.circle,
                                  image: const DecorationImage(
                                    image: AssetImage(kNoProfile),
                                  ),
                                ),
                              ),
                        widthGap(12.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    message.notification?.title ?? "",
                                    style: kRegularTextStyle.copyWith(
                                        fontSize: 15.0),
                                  ),
                                ],
                              ),
                              heightGap(10.0),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      message.notification?.body ?? "",
                                      style: kRegularTextStyle.copyWith(
                                          fontSize: 12.0, color: kGrayA7),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        heightGap(20.0)
                      ],
                    ),
                  ),
                ),
              ],
            ),
            cancelOnTap: () {
              context
                  .read<MatchEngine>()
                  .createLikeApi(true, message.data["id"] ?? "", context);
              Navigator.pop(context);
            },
            onTap: () {
              Navigator.pop(context);
              context
                  .read<MatchEngine>()
                  .createLikeApi(false, message.data["id"] ?? "", context);
            },
          );
        });
  } else if (message.data["type"] == "chat") {
    log("Profile Pic ------>${message.data["userpic"]}");
    Navigator.push(
        navigator.currentContext!,
        MaterialPageRoute(
            builder: (context) => MyChatUI(
                  id: message.data["id"] ?? "",
                  chatId: message.data["id"] ?? "",
                  profilePic:
                      "${ApiConfig.imageUrl}${message.data["userpic"] ?? ""}",
                  name: message.notification?.title,
                )));
  }
  NotificationService.instence.notificationRoute(notification);
}

class NotificationService extends ChangeNotifier {
  static final instence = NotificationService._();
  static String userName = "";
  final messaging = FirebaseMessaging.instance;
  final _localNotifications = FlutterLocalNotificationsPlugin();

  NotificationService._();
  Future<void> checkForInitialMessage() async {
    await Firebase.initializeApp();
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();
    print(
        "initialMessage.notification?.body is ${initialMessage?.notification?.body}");
    if (initialMessage != null) {
      PushNotification notification = PushNotification(
        title: initialMessage.notification?.title,
        body: initialMessage.notification?.body,
      );
      userName = notification.title ?? "";
      showLocalNotification(notification.title ?? "", notification.body ?? "",
          jsonEncode(initialMessage.data));
      String userId = initialMessage.data['id'];

      log("Handling a Notification message: ${notification ?? ""}");
      log(" Notification event: ${initialMessage.toMap() ?? ""}");
      _handleNotification(initialMessage.data);
    }
  }

  Future<void> listenMessage() async {
    final uid = const uuid.Uuid().v4();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      String userId = message.data['id'] ?? "";
      // _handleNotification(userId);
      final RemoteNotification? remotenotification = message.notification;
      print("message.notification?.body is ${message.notification?.body}");

      PushNotification notification = PushNotification(
        title: message.notification?.title,
        body: message.notification?.body,
      );
      userName = notification.title ?? "";
      showLocalNotification(notification.title ?? "", notification.body ?? "",
          jsonEncode(message.data));
      log("Show Diloug message>>>>>>>>>>>>>>>>>>>>>>${message.toMap()}");
      print("show dialog 2");

      if (message.data["type"] == "near") {
        showDialog(
            context: navigator.currentContext!,
            builder: (BuildContext context) {
              print("show near by pop up users 2");
              return NearByDialog(
                titleWidget: Stack(
                  alignment: Alignment.topRight,
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: -50,
                      right: -50,
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                            padding: const EdgeInsets.all(5),
                            margin: const EdgeInsets.symmetric(
                                horizontal: 5.0, vertical: 5.0),
                            decoration: const BoxDecoration(
                                color: kRedDE,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(color: kGrayD9, spreadRadius: 2.0)
                                ]),
                            child: const Icon(
                              Icons.close,
                              color: kBlack,
                            )),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 3),
                      decoration: const BoxDecoration(),
                      child: InkWell(
                        onTap: () {
                          String userId = message.data['id'] ?? "";
                          // print("created by user id ${dataList.createdBy?.id ?? ""}");

                          print("tap for navigation");
                          context
                              .read<LikeProvider>()
                              .callLikeUserDetail(userId, context)
                              .then((value) async {
                            Navigator.push(
                              navigator.currentState!.context,
                              MaterialPageRoute(
                                builder: (context) => MatchDetailsScreen(
                                  detailsID: userId,
                                  whereComeTo: 'nearBy',
                                ),
                              ),
                            );
                          });
                          // Navigator.pop(context);
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => MatchDetailsScreen(
                          //       detailsID: message.data["id"], whereComeTo: 'nearBy',
                          //     ),
                          //   ),
                          // );
                        },
                        child: Row(
                          children: [
                            message.data["userpic"] != null
                                ? CachedNetworkImage(
                                    fit: BoxFit.fill,
                                    imageUrl:
                                        "${ApiConfig.imageUrl}${message.data["userpic"] ?? ""}",
                                    imageBuilder: (context, image) =>
                                        CircleAvatar(
                                      backgroundImage: NetworkImage(
                                          "${ApiConfig.imageUrl}${message.data["userpic"] ?? ""}"),
                                      radius: 30,
                                    ),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                      height: 60,
                                      width: 60,
                                      clipBehavior: Clip.antiAliasWithSaveLayer,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: kGrayA7),
                                        image: const DecorationImage(
                                          image: AssetImage(kNoProfile),
                                        ),
                                      ),
                                    ),
                                    placeholder: (context, url) =>
                                        const CircularProgressIndicator(
                                      color: kRedDE,
                                    ),
                                  )
                                : Container(
                                    height: 60,
                                    width: 60,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: kGrayA7),
                                      shape: BoxShape.circle,
                                      image: const DecorationImage(
                                        image: AssetImage(kNoProfile),
                                      ),
                                    ),
                                  ),
                            widthGap(12.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        message.notification?.title ?? "",
                                        style: kRegularTextStyle.copyWith(
                                            fontSize: 15.0),
                                      ),
                                      kWidthGap(5),

                                      // IconButton(
                                      //     onPressed: () async {
                                      //
                                      //       print(
                                      //           "user id is >>> ${message.data}");
                                      //       await context
                                      //           .read<PopOverProvider>()
                                      //           .userDetailsApi(userId)
                                      //           .then((value) {
                                      //         showModalBottomSheet(
                                      //           context: context,
                                      //           backgroundColor:
                                      //               Colors.transparent,
                                      //           builder: (context) {
                                      //             return Popover(
                                      //               id: userId,
                                      //               child: const SizedBox(),
                                      //             );
                                      //           },
                                      //         );
                                      //       });
                                      //     },
                                      //     icon: const Icon(Icons.info))
                                      // in(child: const Icon(Icons.info))
                                    ],
                                  ),
                                  heightGap(10.0),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          message.notification?.body ?? "",
                                          style: kRegularTextStyle.copyWith(
                                              fontSize: 12.0, color: kGrayA7),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            heightGap(20.0)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                cancelOnTap: () {
                  context
                      .read<MatchEngine>()
                      .createLikeApi(true, message.data["id"] ?? "", context);
                  Navigator.pop(context);
                },
                onTap: () {
                  Navigator.pop(context);
                  context
                      .read<MatchEngine>()
                      .createLikeApi(false, message.data["id"] ?? "", context);
                },
              );
            });
      } else if (message.data["type"] == 'Call') {
        log('inside message.data["type"] == Call');
        sp?.putString(LocalConfig.agoraToken, message.data["agoraToken"]);
        sp?.putString(LocalConfig.callerFcmToken, message.data["callerToken"]);
        sp?.putString(LocalConfig.callType, message.data["callType"]);
        sp?.putString(LocalConfig.callerImage, message.data["image"]);
        if (message.data["action"] == 'dismiss') {
          log('inside message.data["action"] == dismiss');
          log('message.data["action"] :- ${message.data["action"]}');
          log('message.data["type"] :- ${message.data["type"]}');
          FlutterCallkitIncoming.endAllCalls();
          FlutterCallkitIncoming.showMissCallNotification({
            'id': uid,
            'nameCaller': notification.title?.toUpperCase() ?? "",
            'appName': 'Callkit',
            'avatar': message.data['image'],
            'handle': "Missed Call",
            'type': 0,
            "missedCallNotification": {
              "showNotification": true,
              "isShowCallback": true,
              "subtitle": 'Missed call',
              "callbackText": 'Call back',
            },
            'duration': 30000,
            'textAccept': 'Accept',
            'textDecline': 'Decline',
            'textMissedCall': 'Missed call',
            'textCallback': 'Call back',
            'extra': <String, dynamic>{'userId': '1a2b3c4d'},
            'headers': <String, dynamic>{
              'apiKey': 'Abc@123!',
              'platform': 'flutter'
            },
            'android': <String, dynamic>{
              'isCustomNotification': true,
              'isShowLogo': false,
              'isShowCallback': false,
              'ringtonePath': 'system_ringtone_default',
              'backgroundColor': '#0955fa',
              'backgroundUrl': message.data['image'],
              'actionColor': '#4CAF50'
            },
            'ios': <String, dynamic>{
              'iconName': '',
              'handleType': '',
              'supportsVideo': true,
              'maximumCallGroups': 2,
              'maximumCallsPerCallGroup': 1,
              'audioSessionMode': 'default',
              'audioSessionActive': true,
              'audioSessionPreferredSampleRate': 44100.0,
              'audioSessionPreferredIOBufferDuration': 0.005,
              'supportsDTMF': true,
              'supportsHolding': true,
              'supportsGrouping': false,
              'supportsUngrouping': false,
              'ringtonePath': 'system_ringtone_default'
            }
          });
        } else if (message.data["action"] == 'cancel') {
          log('inside message.data["action"] == cancel');
          print('cancel cancel cancel');
          Navigator.pop(navigator.currentContext!);
          // Navigator.pop(navigator.currentContext!);
        } else {
          showCallkitIncoming(uid, remotenotification);
        }
      }
      // else if(message.data["type"] == "chat"){
      //   log("Profile Pic ------>${message.data["userpic"]}");
      //   Navigator.push(
      //       navigator.currentContext!,
      //       MaterialPageRoute(
      //           builder: (context) => MyChatUI(
      //             id: message.data["id"]??"",
      //             chatId:  message.data["id"]??"",
      //             profilePic: "${ApiConfig.imageUrl}${message.data["userpic"] ?? ""}",
      //             name: message.notification?.title,
      //           )));
      // }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      PushNotification notification = PushNotification(
          title: message.notification?.title,
          body: message.notification?.body,
          type: message.data["type"] ?? "",
          id: message.data["id"] ?? "");

      print("nofification tap working");

      log("Handling a Notification message: ${notification ?? ""}");
      log("Show Diloug message>>>>>>>>>>>>>>>>>>>>>>${message.toMap()}");
      print("show dialog 4");
      if (message.data["type"] == "near") {
        String userId = message.data['id'];

        log("Show Diloug message>>>>>>>>>>>>>>>>>>>>>>${message.toMap()}");
        showDialog(
            context: navigator.currentContext!,
            builder: (BuildContext context) {
              print("show near by pop up users 4");
              return NearByDialog(
                titleWidget: Stack(
                  alignment: Alignment.topRight,
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: -50,
                      right: -50,
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                            padding: const EdgeInsets.all(5),
                            margin: const EdgeInsets.symmetric(
                                horizontal: 5.0, vertical: 5.0),
                            decoration: const BoxDecoration(
                                color: kRedDE,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(color: kGrayD9, spreadRadius: 2.0)
                                ]),
                            child: const Icon(
                              Icons.close,
                              color: kBlack,
                            )),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 3),
                      decoration: const BoxDecoration(),
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(navigator.currentState!.context);
                          String userId = message.data['id'] ?? "";
                          // print("created by user id ${dataList.createdBy?.id ?? ""}");
                          context
                              .read<LikeProvider>()
                              .callLikeUserDetail(userId, context)
                              .then((value) async {
                            Navigator.push(
                              navigator.currentState!.context,
                              MaterialPageRoute(
                                builder: (context) => MatchDetailsScreen(
                                  detailsID: userId,
                                  whereComeTo: 'nearBy',
                                ),
                              ),
                            );
                          });
                          // Navigator.pop(context);
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => MatchDetailsScreen(
                          //       detailsID: message.data["id"],whereComeTo: 'nearBy',
                          //     ),
                          //   ),
                          // );
                        },
                        child: Row(
                          children: [
                            message.data["userpic"] != null
                                ? CachedNetworkImage(
                                    fit: BoxFit.fill,
                                    imageUrl:
                                        "${ApiConfig.imageUrl}${message.data["userpic"] ?? ""}",
                                    imageBuilder: (context, image) =>
                                        CircleAvatar(
                                      backgroundImage: NetworkImage(
                                          "${ApiConfig.imageUrl}${message.data["userpic"] ?? ""}"),
                                      radius: 30,
                                    ),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                      height: 60,
                                      width: 60,
                                      clipBehavior: Clip.antiAliasWithSaveLayer,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: kGrayA7),
                                        image: const DecorationImage(
                                          image: AssetImage(kNoProfile),
                                        ),
                                      ),
                                    ),
                                    placeholder: (context, url) =>
                                        const CircularProgressIndicator(
                                      color: kRedDE,
                                    ),
                                  )
                                : Container(
                                    height: 60,
                                    width: 60,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: kGrayA7),
                                      shape: BoxShape.circle,
                                      image: const DecorationImage(
                                        image: AssetImage(kNoProfile),
                                      ),
                                    ),
                                  ),
                            widthGap(12.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        message.notification?.title ?? "",
                                        style: kRegularTextStyle.copyWith(
                                            fontSize: 15.0),
                                      ),
                                    ],
                                  ),
                                  heightGap(10.0),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          message.notification?.body ?? "",
                                          style: kRegularTextStyle.copyWith(
                                              fontSize: 12.0, color: kGrayA7),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            heightGap(20.0)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                cancelOnTap: () {
                  context
                      .read<MatchEngine>()
                      .createLikeApi(true, message.data["id"] ?? "", context);
                  Navigator.pop(context);
                },
                onTap: () {
                  Navigator.pop(context);
                  context
                      .read<MatchEngine>()
                      .createLikeApi(false, message.data["id"] ?? "", context);
                },
              );
            });
      } else if (message.data["type"] == "chat") {
        log("Profile Pic ------>${message.data["userpic"]}");
        Navigator.push(
            navigator.currentContext!,
            MaterialPageRoute(
                builder: (context) => MyChatUI(
                      id: message.data["id"] ?? "",
                      chatId: message.data["id"] ?? "",
                      profilePic:
                          "${ApiConfig.imageUrl}${message.data["userpic"] ?? ""}",
                      name: message.notification?.title,
                    )));
      }
    });

    FirebaseMessaging.onBackgroundMessage(
        (message) => firebaseMessagingBackgroundHandler(message));
  }

  void myBackgroundHandler(NotificationResponse message) {
    print("tap on notification handler");
    // Handle the incoming message or perform necessary tasks

    FirebaseMessaging.onBackgroundMessage(
        (message) => firebaseMessagingBackgroundHandler(message));
    log("Handling background message: $message");
  }

  void notificationRoute(PushNotification notification) {
    if (notification.type == "chat") {
      log("Show title message>>>>>>>>>>>>>>>>>>>>>>${notification.title}");
      log("Show type message>>>>>>>>>>>>>>>>>>>>>>${notification.type}");
      log("Show body message>>>>>>>>>>>>>>>>>>>>>>${notification.body}");
      log("Show name message>>>>>>>>>>>>>>>>>>>>>>${notification.name}");
      log("Show id message>>>>>>>>>>>>>>>>>>>>>>${notification.id}");
      log("Show profilePic message>>>>>>>>>>>>>>>>>>>>>>${notification.profilePic}");
      log("Notification type: ${notification.type}");
      Navigator.push(
          navigator.currentContext!,
          MaterialPageRoute(
              builder: (context) => MyChatUI(
                    id: notification.id,
                    chatId: notification.id,
                    profilePic: notification.profilePic,
                    name: notification.title,
                  )));
      // notification.id;
    } else if (notification.type == "near") {
      Navigator.push(
          navigator.currentContext!,
          MaterialPageRoute(
              builder: (context) => MatchDetailsScreen(
                    detailsID: notification.id,
                    whereComeTo: 'nearBy',
                  )));
    }
  }

  Future<void> registerNotification() async {
    // await Firebase.initializeApp();
    //await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await Future.delayed(const Duration(seconds: 1));

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      await Future.delayed(const Duration(seconds: 1));
      final token = await FirebaseMessaging.instance.getToken() ?? "1234";
      // final token  = '1234';
      sp?.putString(LocalConfig.fcmToken, token ?? "");

      log("Firebase token ========>  $token");
    }
    await listenMessage();
    await checkForInitialMessage();
    await setup();
  }

  Future<void> setup() async {
    const androidInitializationSetting =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInitializationSetting = DarwinInitializationSettings();
    const initSettings = InitializationSettings(
        android: androidInitializationSetting, iOS: iosInitializationSetting);
    await _localNotifications.initialize(initSettings,

        // onDidReceiveBackgroundNotificationResponse: (details) {
        //   print("tap on details ");
        // },
        onDidReceiveNotificationResponse: (details) {
      // print("details is ${details.}")
      String body = details.payload ?? "";
      print("body is $body");
      if (details.notificationResponseType ==
          NotificationResponseType.selectedNotification) {
        // String userId = (jsonDecode(body) as Map<String, dynamic>)['id'];
        Map<String, dynamic> notificationData =
            (jsonDecode(body) as Map<String, dynamic>);
        _handleNotification(notificationData);
      }
      // myBackgroundHandler(details);
    }, onDidReceiveBackgroundNotificationResponse: notificationTapBackground);
  }

  /*static terminatedStateNotificationHandler(BuildContext context) {
    FirebaseMessaging.instance.getInitialMessage().then(
          (RemoteMessage? message) {
        if (message == null) {
          return;
        }
        handleNotification(message, context);
      },
    );
  }*/

  void showLocalNotification(String title, String body, String payload) {
    const androidNotificationDetail =
        AndroidNotificationDetails('0', 'general');

    const iosNotificationDetail = DarwinNotificationDetails();
    const notificationDetails = NotificationDetails(
      iOS: iosNotificationDetail,
      android: androidNotificationDetail,
    );
    _localNotifications.show(0, title, body, notificationDetails,
        payload: payload);
  }

  @pragma('vm:entry-point')
  static void notificationTapBackground(
      NotificationResponse notificationResponse) {
    // ignore: avoid_print
    print('notification(${notificationResponse.id}) action tapped: '
        '${notificationResponse.actionId} with'
        ' payload: ${notificationResponse.payload}');
    if (notificationResponse.input?.isNotEmpty ?? false) {
      // ignore: avoid_print
      print(
          'notification action tapped with input: ${notificationResponse.input}');
    }

    if (notificationResponse.notificationResponseType ==
        NotificationResponseType.selectedNotification) {
      String userId = (jsonDecode(notificationResponse.payload ?? "")
          as Map<String, dynamic>)['id'];
      _handleNotification(
        (jsonDecode(notificationResponse.payload ?? "")
            as Map<String, dynamic>),
      );
    }
    print("values is ${notificationResponse.payload}");
  }

// 65f2d5ee740022ecddda0421 65f2cee1740022ecddd9fb1c
  static Future<void> _handleNotification(
    Map notificationData,
  ) async {
    print("notificaton data we have $notificationData");
    print("user name is : >>> $userName");
    print("type is > ${notificationData["type"]}");
    if (notificationData["type"] == "chat") {
      log("Profile Pic ------>${notificationData["userpic"]}");
      Navigator.push(
          navigator.currentContext!,
          MaterialPageRoute(
              builder: (context) => MyChatUI(
                    id: notificationData["id"] ?? "",
                    chatId: notificationData["id"] ?? "",
                    profilePic:
                        "${ApiConfig.imageUrl}${notificationData["userpic"] ?? ""}",
                    name: userName,
                  )));
      return;
    } else if (notificationData["type"] == "admin") {
      return;
    } else {
      String userId = notificationData['id'];
      await navigator.currentContext!
          .read<LikeProvider>()
          .callLikeUserDetail(userId, navigator.currentContext!);
      Navigator.push(
        navigator.currentContext!,
        MaterialPageRoute(
          builder: (context) => MatchDetailsScreen(
            detailsID: userId,
            whereComeTo: 'nearBy',
          ),
        ),
      );
    }
  }
}

class PushNotification {
  String? title, id;
  String? type;
  String? profilePic;
  String? name;
  String? body;
  PushNotification({
    this.title,
    this.body,
    this.type,
    this.id,
    this.profilePic,
    this.name,
  });
}
