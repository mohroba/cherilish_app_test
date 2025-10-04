
class TransactionModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;

  TransactionModel({this.status, this.success, this.statusText, this.message, this.data});

  TransactionModel.fromJson(Map<String, dynamic> json) {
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
  String? paymentId;
  String? paymentType;
  String? id;
  String? user;
  String? subscription;
  String? transactionId;
  String? createdAt;
  String? updatedAt;
  int? v;

  Data({this.isActive, this.isDeleted, this.paymentId, this.paymentType, this.id, this.user, this.subscription, this.transactionId, this.createdAt, this.updatedAt, this.v});

  Data.fromJson(Map<String, dynamic> json) {
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    paymentId = json["paymentId"];
    paymentType = json["paymentType"];
    id = json["_id"];
    user = json["user"];
    subscription = json["subscription"];
    transactionId = json["transactionId"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["paymentId"] = paymentId;
    data["paymentType"] = paymentType;
    data["_id"] = id;
    data["user"] = user;
    data["subscription"] = subscription;
    data["transactionId"] = transactionId;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}