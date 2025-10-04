import 'dart:async';
import 'dart:developer';

import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';

import '../Response Model/UpdateLocationModel.dart';
import '../function/address.dart';
import '../widget/button.dart';

const kGoogleApiKey = "AIzaSyASt9XlE3yb6gaCFkqVh8epwUdSs0GjeEE";

class AutoCompleteScreen extends StatefulWidget {
  const AutoCompleteScreen({super.key});

  @override
  State<AutoCompleteScreen> createState() => _AutoCompleteScreen();
}

class _AutoCompleteScreen extends State<AutoCompleteScreen> {
  TextEditingController controller = TextEditingController();
  String _currentAddress = "";
  String country = "";
  String? pinCode;
  final Completer<GoogleMapController> _controller = Completer();
  LatLng current = const LatLng(0.0, 0.0);
  CameraPosition? _cameraPosition;

  UpdateLocationModel? locationData;

  var latitude;
  var longitude;

  Future<void> getLocation() async {
    Map<String, dynamic> jsonData = {
      "lat": latitude,
      "long": longitude,
      "address": await getFullAddress(double.parse(longitude.toString()),
          double.parse(latitude.toString())),
      "country": await getCountry(double.parse(longitude.toString()),
          double.parse(latitude.toString())),
    };
    log("JsonData =====> ${jsonData.toString()}");
    return;
  }

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤  USer Own Profile Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: kRedDE,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  log("message");
                },
                child: const Icon(Icons.arrow_back)),
            widthGap(15.0),
            Text(
              AppLocalizations.of(context)?.update_your_location ??
                  'Update Your Location',
              style: kRegularTextStyle.copyWith(
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          _buildGoogleMap(),
          placesAutoCompleteTextField(),
          Positioned(
            bottom: 110,
            right: 12,
            child: _gpsButton(),
          ),
          Positioned(
            bottom: 20,
            right: 60,
            left: 60,
            child: _doneButton(),
          )
        ],
      ),
    );
  }

  InkWell _gpsButton() {
    return InkWell(
      onTap: () async {
        Position position = await _getGeoLocationPosition();
        moveCamera(LatLng(position.latitude, position.longitude), "");
        log("djdbhjdfvn------->$current");
        _currentAddress = controller.text;
        country = await getCountry(position.latitude, position.longitude);

        /*await getFullAddress(
                  double.parse(current.latitude.toString()),
                  double.parse(current.longitude.toString()));*/
        Navigator.pop(context, {
          "latitude": latitude,
          "longitude": longitude,
          "address": _currentAddress,
          "country": country
        });
      },
      child: const Text(""),
    );
  }

  Button _doneButton() {
    return Button(
      onTap: () async {
        log("djdbhjdfvn------->$latitude$longitude");
        _currentAddress = controller.text;
        Navigator.pop(context, {
          "latitude": latitude,
          "longitude": longitude,
          "address": _currentAddress,
          "country": country
        });
      },
      buttonText:
          AppLocalizations.of(context)?.confirm_address ?? 'Confirm Address',
    );
  }

  Container placesAutoCompleteTextField() {
    return Container(
      height: 44,
      margin: const EdgeInsets.only(left: 16, right: 16, top: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: Colors.white,
      ),
      child: GooglePlaceAutoCompleteTextField(
          boxDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color: Colors.transparent,
              border: Border.all(
                color: kGrayD9,
                width: 1.0,
              )),
          textEditingController: controller,
          googleAPIKey: kGoogleApiKey,
          inputDecoration: InputDecoration(
            isDense: true,
            hintText: AppLocalizations.of(context)?.search_your_location ??
                "Search your location",
            enabledBorder: InputBorder.none,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          ),
          debounceTime: 600,
          // countries: const ["in", "fr"],
          isLatLngRequired: true,
          getPlaceDetailWithLatLng: (Prediction prediction) {
            LatLng center = LatLng(
                double.parse(prediction.lat!), double.parse(prediction.lng!));
            moveCamera(center, prediction.description);
          },
          itemClick: (Prediction prediction) {
            controller.text = prediction.description!;
            controller.selection = TextSelection.fromPosition(
                TextPosition(offset: prediction.description!.length));
          }),
    );
  }

  Container _buildGoogleMap() {
    return Container(
      color: Colors.white,
      height: double.infinity,
      width: double.infinity,
      child: Stack(
        children: [
          // placesAutoCompleteTextField(),
          GoogleMap(
            compassEnabled: false,
            mapType: MapType.normal,
            onMapCreated: (controller) async {
              _controller.complete(controller);
              Position position = await _getGeoLocationPosition();
              moveCamera(LatLng(position.latitude, position.longitude), "");
              getAddressFromLatLong(
                  LatLng(position.latitude, position.longitude));
            },
            initialCameraPosition: CameraPosition(
              target: current,
              zoom: 15,
            ),
            onCameraMove: (CameraPosition position) {
              _cameraPosition = position;
            },
            onCameraIdle: () {
              if (_cameraPosition != null) {
                getAddressFromLatLong(_cameraPosition?.target ?? current);
              }
            },
          ),
          const Center(
              child: Icon(
            Icons.location_on,
            color: Colors.red,
            size: 40,
          )),
        ],
      ),
    );
  }

  Future<void> moveCamera(LatLng latLng, String? address) async {
    _currentAddress = address ?? "";
    current = latLng;
    GoogleMapController controller = await _controller.future;
    controller.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(target: latLng, zoom: 15)));
    setState(() {});
  }

  Future<void> getAddressFromLatLong(LatLng position) async {
    List<Placemark> placemarks = await GeocodingPlatform.instance!
        .placemarkFromCoordinates(position.latitude, position.longitude);
    print(placemarks);
    Placemark place = placemarks[0];
    latitude = position.latitude;
    longitude = position.longitude;
    setState(() {
      controller.text =
          '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';
      country = '${place.country}';
    });
  }

  Future<String?> getAddress(LatLng position) async {
    List<Placemark> placemarks = await GeocodingPlatform.instance!
        .placemarkFromCoordinates(position.latitude, position.longitude);
    print(placemarks);
    Placemark place = placemarks[0];
    /*sp!.putString(SpUtil.IsCity, place.country.toString());
    sp!.putString(SpUtil.pinCode, place.postalCode.toString());
    sp!.putString(SpUtil.State, place.locality.toString());*/
    return '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';
  }

  Future<String?> getPostalCode(LatLng position) async {
    List<Placemark> placemarks = await GeocodingPlatform.instance!
        .placemarkFromCoordinates(position.latitude, position.longitude);
    print(placemarks);
    Placemark place = placemarks[0];
    /* sp!.putString(SpUtil.IsCity, place.country.toString());
    sp!.putString(SpUtil.pinCode, place.postalCode.toString());
    sp!.putString(SpUtil.State, place.locality.toString());*/
    return '${place.postalCode}';
  }

  Future<Position> _getGeoLocationPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return Future.error('Location services are disabled.');
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }
}
