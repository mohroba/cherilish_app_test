
class MaritalModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  MaritalModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  MaritalModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    success = json["success"];
    statusText = json["statusText"];
    message = json["message"];
    data = json["data"] == null ? null : Data.fromJson(json["data"]);
    exeTime = json["exeTime"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["status"] = status;
    data["success"] = success;
    data["statusText"] = statusText;
    data["message"] = message;
    data["data"] = data.toJson();
      data["exeTime"] = exeTime;
    return data;
  }
}

class Data {
  List<MaritalData>? data;

  Data({this.data});

  Data.fromJson(Map<String, dynamic> json) {
    data = json["data"] == null ? null : (json["data"] as List).map((e) => MaritalData.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["data"] = data.map((e) => e.toJson()).toList();
      return data;
  }
}

class MaritalData {
  String? name;
  bool? isActive;
  String? id;

  MaritalData({this.name, this.isActive, this.id});

  MaritalData.fromJson(Map<String, dynamic> json) {
    name = json["name"];
    isActive = json["isActive"];
    id = json["_id"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["name"] = name;
    data["isActive"] = isActive;
    data["_id"] = id;
    return data;
  }
}