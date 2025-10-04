import 'dart:developer';

import 'package:cherlish/Netowork%20Service/api_services.dart';
import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';

import '../Response Model/PopUpdateLocationModel.dart';
import '../main.dart';
import '../utils/app_colors.dart';
import '../utils/size_gap.dart';
import '../widget/button.dart';
import '../widget/popup_dilog.dart';
import 'address.dart';

class dialogOpenAppSettings extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final String? message;
  final TextStyle? style;
  final TextStyle? messageStyle;
  final VoidCallback? onTap;

  const dialogOpenAppSettings({
    super.key,
    this.title,
    this.titleWidget,
    this.message,
    this.style,
    this.messageStyle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 0.0,
      backgroundColor: Colors.white,
      title: Text(AppLocalizations.of(context)?.permission_required ??
          'Permission required'),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Button(
                buttonText: AppLocalizations.of(context)?.cancel ?? "CANCEL",
                isOutline: true,
                buttonColor: kRedDE,
                textColor: kPureWhite,
                outlineColor: kRedDE,
                onTap: () async {
                  await Geolocator.openAppSettings();
                },
              ),
            ),
            kWidthGap(10),
            Expanded(
              child: Button(
                isOutline: true,
                buttonColor: kRedFF,
                textColor: kRedDE,
                outlineColor: kRedFF,
                onTap: () {
                  Navigator.pop(context);
                },
                buttonText: AppLocalizations.of(context)?.cancel ?? "CANCEL",
              ),
            )
          ],
        ),
      ],
      content: Text(
        textAlign: TextAlign.center,
        AppLocalizations.of(context)?.you_have_denied_location ??
            'You have denied location permission forever. If you want to use this feature you must need to enable the location\n Go to Settings > Privacy > eMASA TAP > allow location permission',
        style: messageStyle,
      ),
    );
  }
}

class dialogOpenLocationSettings extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final String? message;
  final TextStyle? style;
  final TextStyle? messageStyle;
  final VoidCallback? onTap;

  const dialogOpenLocationSettings({
    super.key,
    this.title,
    this.titleWidget,
    this.message,
    this.style,
    this.messageStyle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 0.0,
      backgroundColor: Colors.white,
      title: Text(AppLocalizations.of(context)?.turn_on_location_service ??
          'Turn on location service!'),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Button(
                buttonText: AppLocalizations.of(context)?.yes ?? "Yes",
                isOutline: true,
                buttonColor: kRedDE,
                textColor: kPureWhite,
                outlineColor: kRedDE,
                onTap: () async {
                  await Geolocator.openLocationSettings();
                },
              ),
            ),
            kWidthGap(10),
            Expanded(
              child: Button(
                isOutline: true,
                buttonColor: kRedFF,
                textColor: kRedDE,
                outlineColor: kRedFF,
                onTap: () {
                  Navigator.pop(context);
                },
                buttonText: AppLocalizations.of(context)?.cancel ?? "CANCEL",
              ),
            )
          ],
        ),
      ],
      content: Text(
        textAlign: TextAlign.center,
        message ?? "",
        style: messageStyle,
      ),
    );
  }
}

class MapController extends ChangeNotifier {
  static double? latitudeValue;

  static double? longitudeValue;

  Position? currentPosition;

  String? _currentAddress;
  LatLng current = const LatLng(0.0, 0.0);

  var lat;

  var long;

  PopUpdateLocationModel? popUpdateLocationModel;

  // Todo:
  PermissionStatus permissionStatus = PermissionStatus.denied;

  String? get currentAddress => _currentAddress;

  Position? get getCurrentPosition => currentPosition;

  double? get latitude => sp?.getDouble(LocalConfig.latitude);

  double? get longitude => sp?.getString(LocalConfig.longitude);

  Future<void> checkAndOpenSettings() async {
    PermissionStatus status = await Permission.location.status;
    if (status.isDenied) {
      openAppSettings();
    }
  }

  Future<Position?> getLocation() async {
    bool serviceEnabled;
    LocationPermission? permission;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission()
          .onError((error, stackTrace) async {
        await Geolocator.openLocationSettings();
        return Future.value(null);
      });

      if (permission == LocationPermission.denied) {
        //return Future.error('Location permissions are denied');
        await showDialog(
            barrierDismissible: false,
            context: navigator.currentContext!,
            builder: (context) => WillPopScope(
                  onWillPop: () {
                    return Future.value(false);
                  },
                  child: PopUp(
                      onTap: () async {
                        exitApp();
                      },
                      message: AppLocalizations.of(context)
                              ?.location_permission_is_mandatory ??
                          "",
                      popupType: PopupType.error),
                ));
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      //return Future.error('Location permissions are permanently denied, we cannot request permissions.');
      await showDialog(
          barrierDismissible: false,
          context: navigator.currentContext!,
          builder: (context) => WillPopScope(
                onWillPop: () {
                  return Future.value(false);
                },
                child: PopUp(
                    onTap: () async {
                      exitApp();
                    },
                    message: AppLocalizations.of(context)
                            ?.location_permission_is_mandatory ??
                        "",
                    popupType: PopupType.error),
              ));
      return null;
    }

    Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.low,
            forceAndroidLocationManager: true)
        .catchError((e) async {
      showSnackBar(
          message: e.toString(),
          isSuccess: false,
          context: navigator.currentState!.context);
      await Geolocator.openLocationSettings();
    });
    currentPosition = position;

    log("Latitude: ${position.latitude}, Longitude: ${position.longitude}");

    await getPlaceMark(position);
    lat = position.latitude;
    long = position.longitude;
    updateLatitudeLongitude(latitudeValue: lat, longitudeValue: long);
    log("user address lat long ----------- >>>>>>>>>: $lat $long");

    notifyListeners();
    return position;
  }

  static Future<void> exitApp({bool? animated}) async {
    await SystemChannels.platform
        .invokeMethod<void>('SystemNavigator.pop', animated);
  }

  Future<String> getPlaceMark(Position position) async {
    List<Placemark> placemarks = await GeocodingPlatform.instance!
        .placemarkFromCoordinates(position.latitude, position.longitude);
    Placemark place = placemarks[0];
    _currentAddress =
        '${place.street}, ${place.subLocality}, ${place.locality}.';
    print("Address: $_currentAddress");
    return _currentAddress!;
  }

  Future<void> locationUpdate(Map<String, dynamic> jsonData) async {
    try {
      http.Response? response = await ApiServices()
          .callPostApi(url: ApiConfig.locationUpdate, jsonData: jsonData);
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> popGetLocation() async {
    print("update location called");
    Map<String, dynamic> jsonData = {
      "lat": currentPosition?.latitude,
      "long": currentPosition?.longitude,
      "country": await getCountry(
          currentPosition?.latitude, currentPosition?.longitude),
      "address": await getFullAddress(
          currentPosition?.latitude, currentPosition?.longitude)
    };
    // showLoader(navigator.currentContext!);
    await apiProvider.callPopUpdateLocationApi(jsonData).then((response) async {
      // Navigator.pop(navigator.currentContext!);
      if (response.success == true) {
        popUpdateLocationModel = response;
        notifyListeners();
      } else {}
    });
    return;
  }

  Future<void> updateLatitudeLongitude(
      {required double latitudeValue, required double longitudeValue}) async {
    await sp?.putString(LocalConfig.latitude, "latitudeValue");
    latitudeValue = latitudeValue;

    await sp?.putString("longitudeKey", LocalConfig.longitude);
    longitudeValue = longitudeValue;
    notifyListeners();
  }
}
