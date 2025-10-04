
class TermsConditionsModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  TermsConditionsModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  TermsConditionsModel.fromJson(Map<String, dynamic> json) {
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
  bool? isActive;
  bool? isDeleted;
  String? id;
  String? name;
  String? description;
  String? slug;
  String? createdAt;
  String? updatedAt;
  int? v;

  Data({this.isActive, this.isDeleted, this.id, this.name, this.description, this.slug, this.createdAt, this.updatedAt, this.v});

  Data.fromJson(Map<String, dynamic> json) {
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    id = json["_id"];
    name = json["name"];
    description = json["description"];
    slug = json["slug"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["_id"] = id;
    data["name"] = name;
    data["description"] = description;
    data["slug"] = slug;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}