
class ProfilePicUploadModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;

  ProfilePicUploadModel({this.status, this.success, this.statusText, this.message, this.data});

  ProfilePicUploadModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    success = json["success"];
    statusText = json["statusText"];
    message = json["message"];
    data = json["data"] == null ? null : Data.fromJson(json["data"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["status"] = status;
    data["success"] = success;
    data["statusText"] = statusText;
    data["message"] = message;
    data["data"] = data.toJson();
      return data;
  }
}

class Data {
  bool? isActive;
  bool? isDeleted;
  List<String>? files;
  String? id;
  String? user;
  String? createdAt;
  String? updatedAt;
  int? v;

  Data({this.isActive, this.isDeleted, this.files, this.id, this.user, this.createdAt, this.updatedAt, this.v});

  Data.fromJson(Map<String, dynamic> json) {
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    files = json["files"] == null ? null : List<String>.from(json["files"]);
    id = json["_id"];
    user = json["user"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    if(files != null) {
      data["files"] = files;
    }
    data["_id"] = id;
    data["user"] = user;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}