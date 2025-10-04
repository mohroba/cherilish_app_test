
class NativeLanguageModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  NativeLanguageModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  NativeLanguageModel.fromJson(Map<String, dynamic> json) {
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
  List<Data1>? data;

  Data({this.data});

  Data.fromJson(Map<String, dynamic> json) {
    data = json["data"] == null ? null : (json["data"] as List).map((e) => Data1.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["data"] = data.map((e) => e.toJson()).toList();
      return data;
  }
}

class Data1 {
  String? name;
  String? code;
  bool? isActive;
  String? id;
  String? createdAt;
  String? updatedAt;

  Data1({this.name, this.code, this.isActive, this.id, this.createdAt, this.updatedAt});

  Data1.fromJson(Map<String, dynamic> json) {
    name = json["name"];
    code = json["code"];
    isActive = json["isActive"];
    id = json["_id"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["name"] = name;
    data["code"] = code;
    data["isActive"] = isActive;
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}