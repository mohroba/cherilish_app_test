class LikeListModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  LikeListModel(
      {this.status,
        this.success,
        this.statusText,
        this.message,
        this.data,
        this.exeTime});

  LikeListModel.fromJson(Map<String, dynamic> json) {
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
  List<Docs>? docs;
  int? totalDocs;
  int? limit;
  int? page;
  int? totalPages;
  int? pagingCounter;
  bool? hasPrevPage;
  bool? hasNextPage;
  dynamic prevPage;
  dynamic nextPage;

  Data(
      {this.docs,
        this.totalDocs,
        this.limit,
        this.page,
        this.totalPages,
        this.pagingCounter,
        this.hasPrevPage,
        this.hasNextPage,
        this.prevPage,
        this.nextPage});

  Data.fromJson(Map<String, dynamic> json) {
    docs = json["docs"] == null
        ? null
        : (json["docs"] as List).map((e) => Docs.fromJson(e)).toList();
    totalDocs = json["totalDocs"];
    limit = json["limit"];
    page = json["page"];
    totalPages = json["totalPages"];
    pagingCounter = json["pagingCounter"];
    hasPrevPage = json["hasPrevPage"];
    hasNextPage = json["hasNextPage"];
    prevPage = json["prevPage"];
    nextPage = json["nextPage"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (docs != null) {
      data["docs"] = docs?.map((e) => e.toJson()).toList();
    }
    data["totalDocs"] = totalDocs;
    data["limit"] = limit;
    data["page"] = page;
    data["totalPages"] = totalPages;
    data["pagingCounter"] = pagingCounter;
    data["hasPrevPage"] = hasPrevPage;
    data["hasNextPage"] = hasNextPage;
    data["prevPage"] = prevPage;
    data["nextPage"] = nextPage;
    return data;
  }
}

class Docs {
  String? id;
  bool? isMatch;
  String? createdBy;
  bool? liked;
  User? user;
  String? createdAt;
  String? updatedAt;
  int? v;

  Docs(
      {this.id,
        this.isMatch,
        this.createdBy,
        this.liked,
        this.user,
        this.createdAt,
        this.updatedAt,
        this.v});

  Docs.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    isMatch = json["isMatch"];
    createdBy = json["created_by"];
    liked = json["liked"];
    user = json["user"] == null ? null : User.fromJson(json["user"]);
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["isMatch"] = isMatch;
    data["created_by"] = createdBy;
    data["liked"] = liked;
    if (user != null) {
      data["user"] = user?.toJson();
    }
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}

class User {
  String? id;
  dynamic profilePic;
  String? firstName;
  Gender? gender;
  String? lastName;
  int? age;
  String? dob;
  String? bio;
  List<String>? mediafiles;

  User(
      {this.id,
        this.profilePic,
        this.firstName,
        this.gender,
        this.lastName,
        this.mediafiles,
        this.age,
        this.dob});

  User.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    profilePic = json["profilePic"];
    firstName = json["firstName"];
    gender = json["gender"] == null ? null : Gender.fromJson(json["gender"]);
    lastName = json["lastName"];
    age = json["age"];
    dob = json["dob"];
    bio = json["bio"];

    mediafiles = json["mediafiles"] == null
        ? null
        : List<String>.from(json["mediafiles"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["profilePic"] = profilePic;
    data["firstName"] = firstName;
    if (gender != null) {
      data["gender"] = gender?.toJson();
    }
    data["lastName"] = lastName;
    data["age"] = age;
    data["bio"] = bio;
    data["dob"] = dob;
    if (mediafiles != null) {
      data["mediafiles"] = mediafiles;
    }
    return data;
  }
}

class Gender {
  String? id;
  bool? isActive;
  String? name;
  String? createdAt;
  String? updatedAt;

  Gender({this.id, this.isActive, this.name, this.createdAt, this.updatedAt});

  Gender.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    isActive = json["isActive"];
    name = json["name"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["isActive"] = isActive;
    data["name"] = name;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}
