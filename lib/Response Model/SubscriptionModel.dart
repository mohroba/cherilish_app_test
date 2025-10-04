class SubscriptionResponseModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  SubscriptionResponseModel(
      {this.status,
        this.success,
        this.statusText,
        this.message,
        this.data,
        this.exeTime});

  SubscriptionResponseModel.fromJson(Map<String, dynamic> json) {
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
    data = json["data"] == null
        ? null
        : (json["data"] as List).map((e) => Data1.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["data"] = data.map((e) => e.toJson()).toList();
      return data;
  }
}

class Data1 {
  String? validityIn;
  bool? isActive;
  bool? isDeleted;
  bool? isMsgAllowed;
  bool? type;
  String? id;
  String? title;
  var price;
  int? validity;
  String? createdAt;
  String? updatedAt;
  int? accessibleProfiles;
  String? description;
  int? msgCount;
  String? productId;
  String? currency;

  Data1(
      {this.validityIn,
        this.productId,
        this.isActive,
        this.isDeleted,
        this.isMsgAllowed,
        this.type,
        this.id,
        this.title,
        this.price,
        this.validity,
        this.createdAt,
        this.updatedAt,
        this.accessibleProfiles,
        this.description,
        this.currency,
        this.msgCount});

  Data1.fromJson(Map<String, dynamic> json) {
    validityIn = json["validity_In"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    isMsgAllowed = json["isMsgAllowed"];
    type = json["type"];
    currency = json["currency"];
    id = json["_id"];
    title = json["title"];
    price = json["price"];
    validity = json["validity"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    accessibleProfiles = json["accessibleProfiles"];
    description = json["description"];
    msgCount = json["msgCount"];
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
    data["price"] = price;
    data["validity"] = validity;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["accessibleProfiles"] = accessibleProfiles;
    data["description"] = description;
    data["msgCount"] = msgCount;
    data["productId"] = productId;
    data["currency"] = currency;
    return data;
  }
}
