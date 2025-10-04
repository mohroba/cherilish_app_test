class Color {
  String? id;
  String? code;
  bool? isActive;

  Color({this.id, this.code, this.isActive});

  Color.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    code = json["code"];
    isActive = json["isActive"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["code"] = code;
    data["isActive"] = isActive;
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
    // data["data"] = data.map((e) => e.toJson()).toList();
    return data;
  }
}

class Data1 {
  String? id;
  String? profilePic;
  bool? isActive;
  String? type;
  dynamic country;
  List<Interests>? interests;
  List<Language>? language;
  var lat;
  var long;
  dynamic package;
  bool? isHideProfile;
  bool? isHideAlbum;
  bool? isVideoCall;
  bool? isShowLocation;
  bool? isHideAge;
  bool? isDeleted;
  bool? isPasswordVerify;
  bool? isOtpVerify;
  dynamic socialId;
  String? loginType;
  List<dynamic>? socialType;
  String? mobileNumber;
  String? dialCode;
  String? deviceToken;
  dynamic otp;
  String? createdAt;
  String? updatedAt;
  var v;
  Location? location;
  String? password;
  var age;
  String? dob;
  String? firstName;
  Gender? gender;
  var height;
  String? lastName;
  MaritalStatus? maritalStatus;
  Religion? religion;
  List? lookingFor;
  String? address;
  Color? color;
  String? email;
  Qualification? qualification;
  ProfileType? profileType;
  var distance;
  List<String>? media;
  bool? isLiked;

  Data1(
      {this.id,
      this.profilePic,
      this.isActive,
      this.type,
      this.country,
      this.interests,
      this.language,
      this.lat,
      this.long,
      this.package,
      this.isHideProfile,
      this.isHideAlbum,
      this.isVideoCall,
      this.isShowLocation,
      this.isHideAge,
      this.isDeleted,
      this.isPasswordVerify,
      this.isOtpVerify,
      this.socialId,
      this.loginType,
      this.socialType,
      this.mobileNumber,
      this.dialCode,
      this.deviceToken,
      this.otp,
      this.createdAt,
      this.updatedAt,
      this.v,
      this.location,
      this.password,
      this.age,
      this.dob,
      this.firstName,
      this.gender,
      this.height,
      this.lastName,
      this.maritalStatus,
      this.religion,
      this.lookingFor,
      this.address,
      this.color,
      this.email,
      this.qualification,
      this.profileType,
      this.distance,
      this.media});

  Data1.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    profilePic = json["profilePic"];
    isActive = json["isActive"];
    type = json["type"];
    country = json["country"];
    interests = json["interests"] == null
        ? null
        : (json["interests"] as List)
            .map((e) => Interests.fromJson(e))
            .toList();
    language = json["language"] == null
        ? null
        : (json["language"] as List).map((e) => Language.fromJson(e)).toList();
    lat = json["lat"];
    long = json["long"];
    package = json["package"];
    isHideProfile = json["isHideProfile"];
    isHideAlbum = json["isHideAlbum"];
    isVideoCall = json["isVideoCall"];
    isShowLocation = json["isShowLocation"];
    isHideAge = json["isHideAge"];
    isDeleted = json["isDeleted"];
    isPasswordVerify = json["isPasswordVerify"];
    isOtpVerify = json["isOtpVerify"];
    socialId = json["socialId"];
    loginType = json["loginType"];
    socialType = json["socialType"] ?? [];
    mobileNumber = json["mobileNumber"];
    dialCode = json["dialCode"];
    deviceToken = json["deviceToken"];
    otp = json["otp"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
    location =
        json["location"] == null ? null : Location.fromJson(json["location"]);
    password = json["password"];
    age = json["age"];
    dob = json["dob"];
    firstName = json["firstName"];
    gender = json["gender"] == null ? null : Gender.fromJson(json["gender"]);
    height = json["height"];
    lastName = json["lastName"];
    maritalStatus = json["maritalStatus"] == null
        ? null
        : MaritalStatus.fromJson(json["maritalStatus"]);
    religion =
        json["religion"] == null ? null : Religion.fromJson(json["religion"]);
    if (json["lookingFor"] is String) {
      lookingFor = [];
      lookingFor?.add(json["lookingFor"]);
    } else {
      lookingFor = json['lookingFor'];
    }
    lookingFor = lookingFor;
    address = json["address"];
    color = json["color"] == null ? null : Color.fromJson(json["color"]);
    email = json["email"];
    qualification = json["qualification"] == null
        ? null
        : Qualification.fromJson(json["qualification"]);
    profileType = json["profileType"] == null
        ? null
        : ProfileType.fromJson(json["profileType"]);
    distance = json["distance"];
    isLiked = json["is_liked"];
    media = json["media"] == null ? null : List<String>.from(json["media"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["profilePic"] = profilePic;
    data["isActive"] = isActive;
    data["type"] = type;
    data["country"] = country;
    if (interests != null) {
      data["interests"] = interests?.map((e) => e.toJson()).toList();
    }
    if (language != null) {
      data["language"] = language?.map((e) => e.toJson()).toList();
    }
    data["lat"] = lat;
    data["long"] = long;
    data["package"] = package;
    data["isHideProfile"] = isHideProfile;
    data["isHideAlbum"] = isHideAlbum;
    data["isVideoCall"] = isVideoCall;
    data["isShowLocation"] = isShowLocation;
    data["isHideAge"] = isHideAge;
    data["isDeleted"] = isDeleted;
    data["isPasswordVerify"] = isPasswordVerify;
    data["isOtpVerify"] = isOtpVerify;
    data["socialId"] = socialId;
    data["loginType"] = loginType;
    if (socialType != null) {
      data["socialType"] = socialType;
    }
    data["mobileNumber"] = mobileNumber;
    data["dialCode"] = dialCode;
    data["deviceToken"] = deviceToken;
    data["otp"] = otp;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    if (location != null) {
      data["location"] = location?.toJson();
    }
    data["password"] = password;
    data["age"] = age;
    data["dob"] = dob;
    data["firstName"] = firstName;
    if (gender != null) {
      data["gender"] = gender?.toJson();
    }
    data["height"] = height;
    data["lastName"] = lastName;
    if (maritalStatus != null) {
      data["maritalStatus"] = maritalStatus?.toJson();
    }
    if (religion != null) {
      data["religion"] = religion?.toJson();
    }
    data["lookingFor"] = lookingFor;
    data["address"] = address;
    if (color != null) {
      data["color"] = color?.toJson();
    }
    data["email"] = email;
    if (qualification != null) {
      data["qualification"] = qualification?.toJson();
    }
    if (profileType != null) {
      data["profileType"] = profileType?.toJson();
    }
    data["distance"] = distance;
    if (media != null) {
      data["media"] = media;
    }
    data["is_liked"] = isLiked;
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

class GuestUserListModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  GuestUserListModel(
      {this.status,
      this.success,
      this.statusText,
      this.message,
      this.data,
      this.exeTime});

  GuestUserListModel.fromJson(Map<String, dynamic> json) {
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
    // data["data"] = data.toJson();
    data["exeTime"] = exeTime;
    return data;
  }
}

class Interests {
  String? id;
  String? createdAt;
  String? icon;
  bool? isActive;
  String? name;
  String? updatedAt;

  Interests(
      {this.id,
      this.createdAt,
      this.icon,
      this.isActive,
      this.name,
      this.updatedAt});

  Interests.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    createdAt = json["createdAt"];
    icon = json["icon"];
    isActive = json["isActive"];
    name = json["name"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["icon"] = icon;
    data["isActive"] = isActive;
    data["name"] = name;
    data["updatedAt"] = updatedAt;
    return data;
  }
}

class Language {
  String? id;
  String? createdAt;
  bool? isActive;
  String? name;
  String? updatedAt;
  String? code;

  Language(
      {this.id,
      this.createdAt,
      this.isActive,
      this.name,
      this.updatedAt,
      this.code});

  Language.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    createdAt = json["createdAt"];
    isActive = json["isActive"];
    name = json["name"];
    updatedAt = json["updatedAt"];
    code = json["code"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["isActive"] = isActive;
    data["name"] = name;
    data["updatedAt"] = updatedAt;
    data["code"] = code;
    return data;
  }
}

class Location {
  String? type;
  List<dynamic>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json["type"];
    coordinates = json["coordinates"] == null
        ? null
        : List<dynamic>.from(json["coordinates"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["type"] = type;
    if (coordinates != null) {
      data["coordinates"] = coordinates;
    }
    return data;
  }
}

class MaritalStatus {
  String? id;
  String? createdAt;
  bool? isActive;
  String? name;
  String? updatedAt;

  MaritalStatus(
      {this.id, this.createdAt, this.isActive, this.name, this.updatedAt});

  MaritalStatus.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    createdAt = json["createdAt"];
    isActive = json["isActive"];
    name = json["name"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["isActive"] = isActive;
    data["name"] = name;
    data["updatedAt"] = updatedAt;
    return data;
  }
}

class ProfileType {
  String? id;
  String? title;
  bool? isActive;
  String? createdAt;
  String? updatedAt;

  ProfileType(
      {this.id, this.title, this.isActive, this.createdAt, this.updatedAt});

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

class Qualification {
  String? id;
  String? createdAt;
  bool? isActive;
  String? name;
  String? updatedAt;

  Qualification(
      {this.id, this.createdAt, this.isActive, this.name, this.updatedAt});

  Qualification.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    createdAt = json["createdAt"];
    isActive = json["isActive"];
    name = json["name"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["isActive"] = isActive;
    data["name"] = name;
    data["updatedAt"] = updatedAt;
    return data;
  }
}

class Religion {
  String? id;
  String? createdAt;
  bool? isActive;
  String? name;
  String? updatedAt;
  bool? isDeleted;

  Religion(
      {this.id,
      this.createdAt,
      this.isActive,
      this.name,
      this.updatedAt,
      this.isDeleted});

  Religion.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    createdAt = json["createdAt"];
    isActive = json["isActive"];
    name = json["name"];
    updatedAt = json["updatedAt"];
    isDeleted = json["isDeleted"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["isActive"] = isActive;
    data["name"] = name;
    data["updatedAt"] = updatedAt;
    data["isDeleted"] = isDeleted;
    return data;
  }
}
