class BannerModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  BannerModel(
      {this.status,
        this.success,
        this.statusText,
        this.message,
        this.data,
        this.exeTime});

  BannerModel.fromJson(Map<String, dynamic> json) {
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
  List<BannerData>? data;

  Data({this.data});

  Data.fromJson(Map<String, dynamic> json) {
    data = json["data"] == null
        ? null
        : (json["data"] as List).map((e) => BannerData.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["data"] = data.map((e) => e.toJson()).toList();
      return data;
  }
}

class BannerData {
  bool? isActive;
  bool? isDeleted;
  String? id;
  String? image;
  String? imgName;
  String? navUrl;
  String? createdAt;
  String? updatedAt;
  int? v;

  BannerData(
      {this.isActive,
        this.isDeleted,
        this.id,
        this.image,
        this.imgName,
        this.navUrl,
        this.createdAt,
        this.updatedAt,
        this.v});

  BannerData.fromJson(Map<String, dynamic> json) {
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    id = json["_id"];
    image = json["image"];
    imgName = json["imgName"];
    navUrl = json["nav_url"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["_id"] = id;
    data["image"] = image;
    data["imgName"] = imgName;
    data["nav_url"] = navUrl;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}
