
class ApplyCouponModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  ApplyCouponModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  ApplyCouponModel.fromJson(Map<String, dynamic> json) {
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
  var actualAmount;
  var discountAmount;
  var finalAmount;
  bool? isApplied;

  Data({this.actualAmount, this.discountAmount, this.finalAmount});

  Data.fromJson(Map<String, dynamic> json) {
    actualAmount = json["actual_amount"];
    discountAmount = json["discount_amount"];
    finalAmount = json["final_amount"];
    isApplied = json["is_applied"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["actual_amount"] = actualAmount;
    data["discount_amount"] = discountAmount;
    data["final_amount"] = finalAmount;
    data["is_applied"] = isApplied;
    return data;
  }
}