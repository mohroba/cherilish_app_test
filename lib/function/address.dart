import 'dart:developer';

import 'package:geocoding/geocoding.dart';

Future<String> getFullAddress(var lat, var lng) async {
  List<Placemark> placemarks = [];
  placemarks =
      await GeocodingPlatform.instance?.placemarkFromCoordinates(lat, lng) ??
          [];

  String fullAddress = "";

  if (placemarks.isNotEmpty) {
    final Placemark address = placemarks.first;
    fullAddress = [
      address.street ?? "",
      address.administrativeArea ?? "",
      address.subAdministrativeArea ?? "",
      address.locality ?? "",
      address.subLocality ?? "",
      address.thoroughfare ?? "",
      address.postalCode ?? "",
      address.country ?? "",
    ].where((part) => part.isNotEmpty).join(', ');
    log("getFullAddress--------------->$fullAddress");
  }

  return fullAddress;
}

Future<String> getCountry(var lat, var lng) async {
  List<Placemark> placemarks = [];
  placemarks =
      await GeocodingPlatform.instance?.placemarkFromCoordinates(lat, lng) ??
          [];

  String fullAddress = "";

  if (placemarks.isNotEmpty) {
    final Placemark address = placemarks.first;
    fullAddress = [
      address.country ?? "",
    ].where((part) => part.isNotEmpty).join(', ');
    log("getFullAddress--------------->$fullAddress");
  }

  return fullAddress;
}
