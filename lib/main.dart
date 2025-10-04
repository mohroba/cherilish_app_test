import 'dart:developer';

import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/Provider/csmProvider.dart';
import 'package:cherlish/Provider/purchase_provider.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/view/Auth/AuthProvider/AuthProvider.dart';
import 'package:cherlish/view/Auth/FileUploadProvider/fileUploadProvider.dart';
import 'package:cherlish/view/Chat/Agora%20Screens/calling_screen.dart';
import 'package:cherlish/view/Chat/Agora%20Screens/sendNotification.dart';
import 'package:cherlish/view/Coupon/CouponProvider.dart';
import 'package:cherlish/view/Home/Tinder%20Widget/swipe_card.dart';
import 'package:cherlish/view/Home/controller/data_controller.dart';
import 'package:cherlish/view/Match/Provider/likeProvider.dart';
import 'package:cherlish/view/Notification/NotificationProvider/notification_provider.dart';
import 'package:cherlish/view/Profile/ProfilePicUploadProvider.dart';
import 'package:cherlish/view/Profile/Profile_Edit_Provider/profile_edit_provider.dart';
import 'package:cherlish/view/Subscription/CheckoutProvider/CheckoutProvider.dart';
import 'package:cherlish/view/splash/splash_view.dart';
import 'package:cherlish/widget/PopOverProvider/PopOverProvider.dart';
import 'package:cherlish/widget/bottom_nav_provider.dart';
import 'package:cherlish/widget/progress_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart' as uuid;

import 'Change Language/AppLanguageProvider.dart';
import 'Netowork Service/api_provider.dart';
import 'Netowork Service/api_services.dart';
import 'Netowork Service/imageUpload.dart';
import 'Netowork Service/local_service/local_config.dart';
import 'Netowork Service/local_service/shared_preferences.dart';
import 'Provider/FilterProvider.dart';
import 'Provider/contact_provider.dart';
import 'Provider/homeProvider.dart';
import 'Provider/registerProvider.dart';
import 'Provider/userLikeListProvider.dart';
import 'Socket_io/socket_service.dart';
import 'firebase_options.dart';
import 'function/location.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  sp = await SpUtil.getInstance();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  // SystemChrome.setSystemUIOverlayStyle(
  //     const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
  navigator = GlobalKey<NavigatorState>();

  final PendingDynamicLinkData? initialLink =
      await FirebaseDynamicLinks.instance.getInitialLink();

  if (initialLink != null) {
    final Uri deepLink = initialLink.link;
    if (deepLink.pathSegments.contains('profile')) {
      final String id = deepLink.queryParameters['id'].toString();
      await sp?.putString(LocalConfig.dynamicLinkKey, 'profile');
      await sp?.putString(LocalConfig.dynamicProfileId, id);
    }
  }

  FirebaseDynamicLinks.instance.onLink.listen(
    (pendingDynamicLinkData) async {
      final Uri deepLink = pendingDynamicLinkData.link;
      if (deepLink.pathSegments.contains('profile')) {
        final String id = deepLink.queryParameters['id'].toString();
        await sp?.putString(LocalConfig.dynamicLinkKey, 'profile');
        await sp?.putString(LocalConfig.dynamicProfileId, id);
      }
    },
  );
  FlutterCallkitIncoming.onEvent.listen((event) async {
    if (event?.name == CallEvent.ACTION_CALL_ACCEPT) {
      log("=======>>>>>>eventbody${event?.body.toString() ?? ""}");
      // if (event?.body["extra"]['agoraToken'] != null) {
      //   navigatorKey?.currentContext?.read<AuthProvider>().setAgoraToken =
      //       event?.body["extra"]['agoraToken'].toString();
      //   navigatorKey?.currentContext?.read<AuthProvider>().setAdvisorToken =
      //       event?.body["extra"]['advisorToken'].toString();
      //   navigatorKey?.currentContext?.read<AuthProvider>().setName =
      //       event?.body['nameCaller'].toString();
      //   navigatorKey?.currentContext?.read<AuthProvider>().setSessionId =
      //       event?.body["extra"]['sessionId'].toString();
      //   navigatorKey?.currentContext?.read<AuthProvider>().setCallTime =
      //       int.parse(event?.body["extra"]['callTime'] ?? "0");
      //   //navigatorKey?.currentContext?.read<AuthProvider>().setCallTime = 3200;
      // }
      final pop = await Navigator.push(
          navigator.currentContext!,
          MaterialPageRoute(
            builder: (context) => CallingScreen(
                sessionId: sp?.getString(LocalConfig.agoraToken),
                remoteUserToken: sp?.getString(LocalConfig.callerFcmToken),
                callType: sp?.getString(LocalConfig.callType),
                callerImage: sp?.getString(LocalConfig.userProfile),
                remoteUserImage: sp?.getString(LocalConfig.callerImage)),
          ));
      //
      if (pop == true) {
        await FlutterCallkitIncoming.endAllCalls();
      }
    } else if (event?.name == CallEvent.ACTION_CALL_DECLINE) {
      log("=======>>>>>>eventbody ACTION_CALL_DECLINE ${event?.body.toString() ?? ""}");
      await fcmToken.sendNotification(
          cancel: "cancel",
          agoraToken: sp?.getString(LocalConfig.agoraToken),
          fcmToken: sp?.getString(LocalConfig.callerFcmToken),
          selfToken: sp?.getString(LocalConfig.fcmToken),
          callType: sp?.getString(LocalConfig.callType));
      await FlutterCallkitIncoming.endAllCalls();
    } else if (event?.name == CallEvent.ACTION_CALL_ENDED) {
      // if (sharedPrefs?.getBool("joined") == false) {
      //   await FlutterCallkitIncoming.endAllCalls();
      //   // FCMToken().sendNotification(
      //   //     fcmToken: navigatorKey!.currentContext!.read<AuthProvider>().getAdvisorToken,
      //   //     body: {"title": "Expathy", "body": "Call Ended", "mutable_content": true, "sound": "Tri-tone"},
      //   //     data: {"action": "cancel", "type": "Call"});
      // }
    } else if (event?.name == CallEvent.ACTION_CALL_TIMEOUT) {
      log("=======>>>>>>eventbody ACTION_CALL_TIMEOUT ${event?.body.toString() ?? ""}");
      await fcmToken.sendNotification(
          cancel: "cancel",
          agoraToken: sp?.getString(LocalConfig.agoraToken),
          fcmToken: sp?.getString(LocalConfig.callerFcmToken),
          selfToken: sp?.getString(LocalConfig.fcmToken),
          callType: sp?.getString(LocalConfig.callType));

      //   FCMToken().sendNotification(
      //       fcmToken: sp?.getString(LocalConfig.callerFcmToken),
      //       cancel: "cancel");
    }
  });
  FirebaseMessaging.onBackgroundMessage(messageHandler);
  // if (Platform.isIOS) {
  //   var a = await FlutterCallkitIncoming.getDevicePushTokenVoIP();
  //
  //   sharedPrefs?.setString(AppStrings.VOIP_TOKEN, a ?? '');
  // }
  // runApp(
  //     MultiProvider(providers: AppProvider.appProviders, child: const MyApp()));
  log("message rendered");
  runApp(const MyApp());
}

ApiProvider apiProvider = ApiProvider();
ApiServices apiService = ApiServices();
bool? isIntroComplete;

late GlobalKey<NavigatorState> navigator;

GlobalKey<NavigatorState>? navigatorKey;

SpUtil? sp;

void changeAppLanguage(BuildContext context, Locale newLocale) {
  Provider.of<AppLanguageProvider>(context, listen: false)
      .changeLanguage(newLocale);
}

@pragma("vm:entry-point")
Future<void> messageHandler(RemoteMessage message) async {
  final uid = const uuid.Uuid().v4();

  final RemoteNotification? notification = message.notification;
  final AndroidNotification? android = message.notification?.android;
  print("===========>>>>>>>${notification?.body ?? ""}");
  if (notification != null) {
    //   if (message.data['type'] == 'Text') {
    //     // displayNotification(notification, android);
    //     // displayNotification(notification, android);
    //   } else if (message.data['type'] == 'Call') {
    //     navigatorKey?.currentContext?.read<AuthProvider>().setAgoraToken =
    //     message.data['agoraToken'];
    //     navigatorKey?.currentContext?.read<AuthProvider>().setAdvisorToken =
    //     message.data['advisorToken'];
    //     navigatorKey?.currentContext?.read<AuthProvider>().setSessionId =
    //     message.data['sessionId'];
    //     navigatorKey?.currentContext?.read<AuthProvider>().setCallTime =
    //         int.parse(message.data['callTime']);
    //
    //     if (message.data['action'] == 'cancel') {
    //       Navigator.pop(navigatorKey!.currentContext!);
    //     } else if (message.data['action'] == 'dismiss') {
    //       FlutterCallkitIncoming.endAllCalls();
    //       FlutterCallkitIncoming.showMissCallNotification({
    //         'id': uid,
    //         'nameCaller': notification.title?.toUpperCase() ?? "",
    //         'appName': 'Expathy',
    //         'avatar': message.data['image'],
    //         'handle': "Missed Call",
    //         'type': 0,
    //         "missedCallNotification": {
    //           "showNotification": true,
    //           "isShowCallback": true,
    //           "subtitle": 'Missed call',
    //           "callbackText": 'Call back',
    //         },
    //         'duration': 30000,
    //         'textAccept': 'Accept',
    //         'textDecline': 'Decline',
    //         'textMissedCall': 'Missed call',
    //         'textCallback': 'Call back',
    //         'extra': <String, dynamic>{'userId': '1a2b3c4d'},
    //         'headers': <String, dynamic>{
    //           'apiKey': 'Abc@123!',
    //           'platform': 'flutter'
    //         },
    //         'android': <String, dynamic>{
    //           'isCustomNotification': true,
    //           'isShowLogo': false,
    //           'isShowCallback': false,
    //           'ringtonePath': 'system_ringtone_default',
    //           'backgroundColor': '#0955fa',
    //           'backgroundUrl': message.data['image'],
    //           'actionColor': '#4CAF50'
    //         },
    //         'ios': <String, dynamic>{
    //           'iconName': '',
    //           'handleType': '',
    //           'supportsVideo': true,
    //           'maximumCallGroups': 2,
    //           'maximumCallsPerCallGroup': 1,
    //           'audioSessionMode': 'default',
    //           'audioSessionActive': true,
    //           'audioSessionPreferredSampleRate': 44100.0,
    //           'audioSessionPreferredIOBufferDuration': 0.005,
    //           'supportsDTMF': true,
    //           'supportsHolding': true,
    //           'supportsGrouping': false,
    //           'supportsUngrouping': false,
    //           'ringtonePath': 'system_ringtone_default'
    //         }
    //       });
    //     } else {
    //       showCallkitIncoming(uid, notification);
    //     }
    //   } else {
    //     displayNotification(notification, android);
    //   }
  }
}

Future<void> showCallkitIncoming(String uuid,
    [RemoteNotification? notification]) async {
  log('message showCallkitIncoming');
  var params = <String, dynamic>{
    'id': uuid,
    'nameCaller': notification?.title?.toUpperCase() ?? '',
    'appName': 'Cherlis',
    'avatar': sp?.getString(LocalConfig.callerImage),
    'handle': sp?.getString(LocalConfig.callType) == 'Video'
        ? "Video Call..."
        : "Voice Call...",
    'type': 1,
    'duration': 30000,
    'textAccept': 'Accept',
    'textDecline': 'Decline',
    'textMissedCall': 'Missed call',
    'textCallback': 'Call back',
    'extra': <String, dynamic>{'userId': '1a2b3c4d'},
    'headers': <String, dynamic>{'apiKey': 'Abc@123!', 'platform': 'flutter'},
    'android': <String, dynamic>{
      'isCustomNotification': false,
      'isShowLogo': false,
      'isShowCallback': false,
      'ringtonePath': 'system_ringtone_default',
      'backgroundColor': '#ebd5d3',
      'backgroundUrl': sp?.getString(LocalConfig.callerImage),
      'actionColor': '#0a0a0a'
    },
    'ios': <String, dynamic>{
      'appName': 'CallKeepDemo',
      'imageName': 'AppIcon-VoIPKit',
      'handleType': 'generic',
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
  };

  await FlutterCallkitIncoming.showCallkitIncoming(params);
}

// Amit
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Progress()),
        ChangeNotifierProvider(
          create: (_) => PurchaseProvider(),
        ),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => SocketService()),
        ChangeNotifierProvider(create: (_) => UserLikeListProvider()),
        ChangeNotifierProvider(create: (_) => MatchEngine()),
        ChangeNotifierProvider(create: (_) => FileUploadProviderModel()),
        ChangeNotifierProvider(create: (_) => MapController()),
        ChangeNotifierProvider(create: (_) => ProfilePicProviderModel()),
        ChangeNotifierProvider(create: (_) => ApiProvider()),
        ChangeNotifierProvider(create: (_) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (_) => LikeProvider()),
        ChangeNotifierProvider(create: (_) => CouponProvider()),
        ChangeNotifierProvider(create: (_) => PopOverProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => CheckoutProvider()),
        ChangeNotifierProvider(create: (_) => ImageUploadApi()),
        ChangeNotifierProvider(create: (_) => BottomNavProvider()),
        ChangeNotifierProvider(create: (_) => RegisterProvider()),
        ChangeNotifierProvider(create: (_) => FilterProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => ContactProvider()),
        ChangeNotifierProvider(create: (_) => CSMProvider()),
        ChangeNotifierProvider(create: (_) => ProfileEditProvider()),
        ChangeNotifierProvider(create: (_) => DataController()),
      ],
      builder: (context, child) {
        Provider.of<AppLanguageProvider>(context, listen: false).fetchLocale();
        return MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          navigatorKey: navigator,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Provider.of<AppLanguageProvider>(context).appLocale,
          title: 'Cherlish',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            scaffoldBackgroundColor: kPureWhite,
            useMaterial3: false,
          ),
          home: const SplashView(),
          builder: EasyLoading.init(),
        );
      },
    );
  }
}

// amit
enum Swipe { left, right, none }
