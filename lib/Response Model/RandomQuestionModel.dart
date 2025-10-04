/*

class RandomQuestionModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  RandomQuestionModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  RandomQuestionModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    success = json["success"];
    statusText = json["statusText"];
    message = json["message"];
    data = json["data"] == null ? null : Data.fromJson(json["data"]);
    exeTime = json["exeTime"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["status"] = status;
    _data["success"] = success;
    _data["statusText"] = statusText;
    _data["message"] = message;
    if(data != null) {
      _data["data"] = data?.toJson();
    }
    _data["exeTime"] = exeTime;
    return _data;
  }
}

class Data {
  String? id;
  bool? isActive;
  bool? isDeleted;
  String? title;
  List<Options>? options;
  String? media;
  String? mediaType;
  String? mediaName;
  String? createdAt;
  String? updatedAt;
  int? v;

  Data({this.id, this.isActive, this.isDeleted, this.title, this.options, this.media, this.mediaType, this.mediaName, this.createdAt, this.updatedAt, this.v});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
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
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["_id"] = id;
    _data["isActive"] = isActive;
    _data["isDeleted"] = isDeleted;
    _data["title"] = title;
    if(options != null) {
      _data["options"] = options?.map((e) => e.toJson()).toList();
    }
    _data["media"] = media;
    _data["media_type"] = mediaType;
    _data["media_name"] = mediaName;
    _data["createdAt"] = createdAt;
    _data["updatedAt"] = updatedAt;
    _data["__v"] = v;
    return _data;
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
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(tags != null) {
      _data["tags"] = tags;
    }
    _data["_id"] = id;
    _data["option"] = option;
    return _data;
  }
}*/



class RandomQuestionModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  RandomQuestionModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  RandomQuestionModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  bool? isActive;
  bool? isDeleted;
  dynamic media;
  String? title;
  List<Options>? options;
  int? v;
  String? createdAt;
  String? updatedAt;

  Data({this.id, this.isActive, this.isDeleted, this.media, this.title, this.options, this.v, this.createdAt, this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    media = json["media"];
    title = json["title"];
    options = json["options"] == null ? null : (json["options"] as List).map((e) => Options.fromJson(e)).toList();
    v = json["__v"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["media"] = media;
    data["title"] = title;
    if(options != null) {
      data["options"] = options?.map((e) => e.toJson()).toList();
    }
    data["__v"] = v;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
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