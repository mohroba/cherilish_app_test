class OneNotificationReadModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  // DataNotification? data;
  int? exeTime;

  OneNotificationReadModel(
      {this.status,
      this.success,
      this.statusText,
      this.message,
      // this.data,
      this.exeTime});

  OneNotificationReadModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    success = json["success"];
    statusText = json["statusText"];
    message = json["message"];
    // data =
    //     json["data"] == null ? null : DataNotification.fromJson(json["data"]);
    exeTime = json["exeTime"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["status"] = status;
    data["success"] = success;
    data["statusText"] = statusText;
    data["message"] = message;
    // if (data != null) {
    //   _data["data"] = data?.toJson();
    // }
    data["exeTime"] = exeTime;
    return data;
  }
}
