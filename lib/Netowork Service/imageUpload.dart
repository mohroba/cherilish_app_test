import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ImageUploadApi extends ChangeNotifier {


  Future<bool> checkInternet() async {
    try {
      final response = await http.get(Uri.parse("https://www.google.com"));

      if (response.statusCode == 200) {
        return true; // Internet is available
      } else {
        return false; // Internet is not available
      }
    } catch (e) {
      return false; // Error occurred, assume no internet
    }
  }

  Future<ResponseHelper> uploadImage(File? image) async {

     String? url;
    if (image == null) {
      return ResponseHelper(null, "no image uploaded", false);
    }
    final isInternet = await checkInternet();
    if (isInternet) {
      try {
        final request = http.MultipartRequest(
            "POST", Uri.parse(url??""));
        request.files.add(await http.MultipartFile.fromPath(
          'image',
          image.path,
        ));
        var response = await request.send();
        if (response.statusCode == 200) {
          final jsonResponse = await response.stream.bytesToString();

          return ResponseHelper(
              jsonDecode(jsonResponse)["data"], "image uploaded", true);
        } else {
          return ResponseHelper(null, "something went wrong", false);
        }
      } on Exception catch (e) {
        return ResponseHelper(null, "$e", false);
      }
    } else {
      return ResponseHelper(null, "No internet", false);
    }
  }
}

class ResponseHelper {
  dynamic body;
  bool status = false;
  String? message;
  ResponseHelper(this.body, this.message, this.status);
}
