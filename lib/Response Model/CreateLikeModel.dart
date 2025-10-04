
class CreateLikeModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;

  CreateLikeModel({this.status, this.success, this.statusText, this.message, this.data});

  CreateLikeModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? createdBy;
  bool? liked;
  String? user;
  String? createdAt;
  String? updatedAt;
  var v;

  Data({this.id, this.createdBy, this.liked, this.user, this.createdAt, this.updatedAt, this.v});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    createdBy = json["created_by"];
    liked = json["liked"];
    user = json["user"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["created_by"] = createdBy;
    data["liked"] = liked;
    data["user"] = user;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}