
class NotificationCountModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  NotificationCountModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  NotificationCountModel.fromJson(Map<String, dynamic> json) {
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
  int? count;

  Data({this.count});

  Data.fromJson(Map<String, dynamic> json) {
    count = json["count"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["count"] = count;
    return data;
  }
}