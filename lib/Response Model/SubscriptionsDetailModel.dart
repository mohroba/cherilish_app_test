class SubscriptionsDetailModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  SubscriptionsDetailModel(
      {this.status,
        this.success,
        this.statusText,
        this.message,
        this.data,
        this.exeTime});

  SubscriptionsDetailModel.fromJson(Map<String, dynamic> json) {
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
  String? validityIn;
  bool? isActive;
  bool? isDeleted;
  bool? isMsgAllowed;
  bool? type;
  String? id;
  String? title;
  String? slug;
  var price;
  int? validity;
  String? description;
  int? msgCount;
  int? accessibleProfiles;
  String? createdAt;
  String? updatedAt;
  int? v;
  String? currency;
  String? productId;

  Data(
      {this.validityIn,
        this.isActive,
        this.isDeleted,
        this.isMsgAllowed,
        this.type,
        this.id,
        this.currency,
        this.title,
        this.slug,
        this.price,
        this.validity,
        this.description,
        this.msgCount,
        this.accessibleProfiles,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.productId});

  Data.fromJson(Map<String, dynamic> json) {
    validityIn = json["validity_In"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    isMsgAllowed = json["isMsgAllowed"];
    type = json["type"];
    id = json["_id"];
    currency = json["currency"];
    title = json["title"];
    slug = json["slug"];
    price = json["price"];
    validity = json["validity"];
    description = json["description"];
    msgCount = json["msgCount"];
    accessibleProfiles = json["accessibleProfiles"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
    productId = json["productId"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["validity_In"] = validityIn;
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["isMsgAllowed"] = isMsgAllowed;
    data["type"] = type;
    data["_id"] = id;
    data["title"] = title;
    data["slug"] = slug;
    data["price"] = price;
    data["validity"] = validity;
    data["description"] = description;
    data["msgCount"] = msgCount;
    data["accessibleProfiles"] = accessibleProfiles;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    data["currency"] = currency;
    data["productId"] = productId;
    return data;
  }
}
