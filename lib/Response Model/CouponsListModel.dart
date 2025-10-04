
class CouponsListModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  CouponsListModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  CouponsListModel.fromJson(Map<String, dynamic> json) {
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
  List<CouponData>? data;

  Data({this.data});

  Data.fromJson(Map<String, dynamic> json) {
    data = json["data"] == null ? null : (json["data"] as List).map((e) => CouponData.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["data"] = data.map((e) => e.toJson()).toList();
      return data;
  }
}

class CouponData {
  String? slug;
  int? useCount;
  int? userCount;
  bool? isActive;
  bool? isDeleted;
  List<dynamic>? users;
  String? id;
  String? code;
  String? discription;
  String? title;
  int? discount;
  String? startDate;
  String? endDate;
  int? v;
  String? createdAt;
  String? updatedAt;

  CouponData({this.slug, this.useCount, this.userCount, this.isActive, this.isDeleted, this.code, this.discription, this.users, this.id, this.title, this.discount, this.startDate, this.endDate, this.v, this.createdAt, this.updatedAt});

  CouponData.fromJson(Map<String, dynamic> json) {
    slug = json["slug"];
    useCount = json["use_count"];
    userCount = json["user_count"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    users = json["users"] ?? [];
    id = json["_id"];
    code = json["code"];
    discription = json["discription"];
    title = json["title"];
    discount = json["discount"];
    startDate = json["start_date"];
    endDate = json["end_date"];
    v = json["__v"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["slug"] = slug;
    data["use_count"] = useCount;
    data["user_count"] = userCount;
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    if(users != null) {
      data["users"] = users;
    }
    data["code"] = code;
    data["discription"] = discription;
    data["_id"] = id;
    data["title"] = title;
    data["discount"] = discount;
    data["start_date"] = startDate;
    data["end_date"] = endDate;
    data["__v"] = v;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}