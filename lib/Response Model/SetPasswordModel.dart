
class SetPasswordModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  SetPasswordModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  SetPasswordModel.fromJson(Map<String, dynamic> json) {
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
  dynamic profilePic;
  bool? isActive;
  String? type;
  dynamic country;
  List<dynamic>? interests;
  List<dynamic>? language;
  int? lat;
  int? long;
  dynamic package;
  List<LookingFor>? lookingFor;
  bool? isHideProfile;
  bool? isHideAlbum;
  bool? isVideoCall;
  bool? isShowLocation;
  bool? isHideAge;
  bool? isDeleted;
  String? mobileNumber;
  String? dialCode;
  String? createdAt;
  String? updatedAt;
  Location? location;
  String? firstName;
  Gender? gender;
  String? lastName;
  ProfileType? profileType;
  List<dynamic>? qualification;

  Data({this.id, this.profilePic, this.isActive, this.type, this.country, this.interests, this.language, this.lat, this.long, this.package, this.lookingFor, this.isHideProfile, this.isHideAlbum, this.isVideoCall, this.isShowLocation, this.isHideAge, this.isDeleted, this.mobileNumber, this.dialCode, this.createdAt, this.updatedAt, this.location, this.firstName, this.gender, this.lastName, this.profileType, this.qualification});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    profilePic = json["profilePic"];
    isActive = json["isActive"];
    type = json["type"];
    country = json["country"];
    interests = json["interests"] ?? [];
    language = json["language"] ?? [];
    lat = json["lat"];
    long = json["long"];
    package = json["package"];
    lookingFor = json["lookingFor"] == null ? null : (json["lookingFor"] as List).map((e) => LookingFor.fromJson(e)).toList();
    isHideProfile = json["isHideProfile"];
    isHideAlbum = json["isHideAlbum"];
    isVideoCall = json["isVideoCall"];
    isShowLocation = json["isShowLocation"];
    isHideAge = json["isHideAge"];
    isDeleted = json["isDeleted"];
    mobileNumber = json["mobileNumber"];
    dialCode = json["dialCode"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    location = json["location"] == null ? null : Location.fromJson(json["location"]);
    firstName = json["firstName"];
    gender = json["gender"] == null ? null : Gender.fromJson(json["gender"]);
    lastName = json["lastName"];
    profileType = json["profileType"] == null ? null : ProfileType.fromJson(json["profileType"]);
    qualification = json["qualification"] ?? [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["profilePic"] = profilePic;
    data["isActive"] = isActive;
    data["type"] = type;
    data["country"] = country;
    if(interests != null) {
      data["interests"] = interests;
    }
    if(language != null) {
      data["language"] = language;
    }
    data["lat"] = lat;
    data["long"] = long;
    data["package"] = package;
    if(lookingFor != null) {
      data["lookingFor"] = lookingFor?.map((e) => e.toJson()).toList();
    }
    data["isHideProfile"] = isHideProfile;
    data["isHideAlbum"] = isHideAlbum;
    data["isVideoCall"] = isVideoCall;
    data["isShowLocation"] = isShowLocation;
    data["isHideAge"] = isHideAge;
    data["isDeleted"] = isDeleted;
    data["mobileNumber"] = mobileNumber;
    data["dialCode"] = dialCode;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    if(location != null) {
      data["location"] = location?.toJson();
    }
    data["firstName"] = firstName;
    if(gender != null) {
      data["gender"] = gender?.toJson();
    }
    data["lastName"] = lastName;
    if(profileType != null) {
      data["profileType"] = profileType?.toJson();
    }
    if(qualification != null) {
      data["qualification"] = qualification;
    }
    return data;
  }
}

class ProfileType {
  String? id;
  String? title;
  bool? isActive;
  String? createdAt;
  String? updatedAt;

  ProfileType({this.id, this.title, this.isActive, this.createdAt, this.updatedAt});

  ProfileType.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    title = json["title"];
    isActive = json["isActive"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["title"] = title;
    data["isActive"] = isActive;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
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

class Location {
  Location();

  Location.fromJson(Map<String, dynamic> json);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    return data;
  }
}

class LookingFor {
  String? id;
  bool? isActive;
  String? name;
  String? createdAt;
  String? updatedAt;

  LookingFor({this.id, this.isActive, this.name, this.createdAt, this.updatedAt});

  LookingFor.fromJson(Map<String, dynamic> json) {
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