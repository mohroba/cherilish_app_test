
class QuestionListModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  QData? data;
  int? exeTime;

  QuestionListModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  QuestionListModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    success = json["success"];
    statusText = json["statusText"];
    message = json["message"];
    data = json["data"] == null ? null : QData.fromJson(json["data"]);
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

class QData {
  List<QuestionData>? data;

  QData({this.data});

  QData.fromJson(Map<String, dynamic> json) {
    data = json["data"] == null ? null : (json["data"] as List).map((e) => QuestionData.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["data"] = data.map((e) => e.toJson()).toList();
      return data;
  }
}

class QuestionData {
  bool? isActive;
  bool? isDeleted;
  String? id;
  List<dynamic>? users;
  String? title;
  List<Options>? options;
  String? media;
  String? mediaType;
  String? mediaName;
  String? createdAt;
  String? updatedAt;
  int? v;

  QuestionData({this.isActive, this.isDeleted, this.id, this.users, this.title, this.options, this.media, this.mediaType, this.mediaName, this.createdAt, this.updatedAt, this.v});

  QuestionData.fromJson(Map<String, dynamic> json) {
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    id = json["_id"];
    users = json["users"] ?? [];
    title = json["title"];
    options = json["options"] == null ? null : (json["options"] as List).map((e) => Options.fromJson(e)).toList();
    media = json["media"];
    mediaType = json["media_type"];
    mediaName = json["media_name"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["_id"] = id;
    if(users != null) {
      data["users"] = users;
    }
    data["title"] = title;
    if(options != null) {
      data["options"] = options?.map((e) => e.toJson()).toList();
    }
    data["media"] = media;
    data["media_type"] = mediaType;
    data["media_name"] = mediaName;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}

class Options {
  List<String>? tags;
  String? id;
  String? option;

  Options({this.tags, this.id, this.option});

  Options.fromJson(Map<String, dynamic> json) {
    tags = json["tags"] == null ? null : List<String>.from(json["tags"]);
    id = json["_id"];
    option = json["option"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if(tags != null) {
      data["tags"] = tags;
    }
    data["_id"] = id;
    data["option"] = option;
    return data;
  }
}