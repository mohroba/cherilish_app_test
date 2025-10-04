
class LikeUserDetailModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  LikeUserDetailModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  LikeUserDetailModel.fromJson(Map<String, dynamic> json) {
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
  List<Interests>? interests;
  List<Language>? language;
  var lat;
  var long;
  String? package;
  bool? isHideProfile;
  bool? isHideAlbum;
  bool? isVideoCall;
  bool? isShowLocation;
  bool? isHideAge;
  bool? isDeleted;
  dynamic socialId;
  String? loginType;
  List<dynamic>? socialType;
  String? mobileNumber;
  String? dialCode;
  String? createdAt;
  String? updatedAt;
  Location? location;
  String? firstName;
  Gender? gender;
  String? lastName;
  ProfileType? profileType;
  LookingFor? lookingFor;
  String? address;
  var age;
  String? bio;
  ColorData? color;
  String? dob;
  String? email;
  var height;
  MaritalStatus? maritalStatus;
  Profession? profession;
  Qualification? qualification;
  Religion? religion;
  List<String>? media;
  bool? isPremium;
  bool? isLiked;
  bool? isMatched;
  var distance;

  Data({this.id, this.profilePic,this.isLiked,this.isMatched, this.isActive, this.type, this.country, this.interests, this.language, this.lat, this.long, this.package, this.isHideProfile, this.isHideAlbum, this.isVideoCall, this.isShowLocation, this.isHideAge, this.isDeleted, this.socialId, this.loginType, this.socialType, this.mobileNumber, this.dialCode, this.createdAt, this.updatedAt, this.location, this.firstName, this.gender, this.lastName, this.profileType, this.lookingFor, this.address, this.age, this.bio, this.color, this.dob, this.email, this.height, this.maritalStatus, this.profession, this.qualification, this.religion, this.media, this.isPremium, this.distance});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    profilePic = json["profilePic"];
    isActive = json["isActive"];
    type = json["type"];
    country = json["country"];
    interests = json["interests"] == null ? null : (json["interests"] as List).map((e) => Interests.fromJson(e)).toList();
    language = json["language"] == null ? null : (json["language"] as List).map((e) => Language.fromJson(e)).toList();
    lat = json["lat"];
    long = json["long"];
    package = json["package"];
    isHideProfile = json["isHideProfile"];
    isHideAlbum = json["isHideAlbum"];
    isVideoCall = json["isVideoCall"];
    isShowLocation = json["isShowLocation"];
    isHideAge = json["isHideAge"];
    isDeleted = json["isDeleted"];
    socialId = json["socialId"];
    loginType = json["loginType"];
    socialType = json["socialType"] ?? [];
    mobileNumber = json["mobileNumber"];
    dialCode = json["dialCode"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    location = json["location"] == null ? null : Location.fromJson(json["location"]);
    firstName = json["firstName"];
    gender = json["gender"] == null ? null : Gender.fromJson(json["gender"]);
    lastName = json["lastName"];
    profileType = json["profileType"] == null ? null : ProfileType.fromJson(json["profileType"]);
    lookingFor = json["lookingFor"] == null ? null : LookingFor.fromJson(json["lookingFor"]);
    address = json["address"];
    age = json["age"];
    bio = json["bio"];
    color = json["color"] == null ? null : ColorData.fromJson(json["color"]);
    dob = json["dob"];
    email = json["email"];
    height = json["height"];
    maritalStatus = json["maritalStatus"] == null ? null : MaritalStatus.fromJson(json["maritalStatus"]);
    profession = json["profession"] == null ? null : Profession.fromJson(json["profession"]);
    qualification = json["qualification"] == null ? null : Qualification.fromJson(json["qualification"]);
    religion = json["religion"] == null ? null : Religion.fromJson(json["religion"]);
    media = json["media"] == null ? null : List<String>.from(json["media"]);
    isPremium = json["isPremium"];
    isLiked = json["is_liked"];
    isMatched = json["is_match"];
    distance = json["distance"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["profilePic"] = profilePic;
    data["isActive"] = isActive;
    data["type"] = type;
    data["country"] = country;
    if(interests != null) {
      data["interests"] = interests?.map((e) => e.toJson()).toList();
    }
    if(language != null) {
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
    data["socialId"] = socialId;
    data["loginType"] = loginType;
    if(socialType != null) {
      data["socialType"] = socialType;
    }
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
    if(lookingFor != null) {
      data["lookingFor"] = lookingFor?.toJson();
    }
    data["address"] = address;
    data["age"] = age;
    data["bio"] = bio;
    if(color != null) {
      data["color"] = color?.toJson();
    }
    data["dob"] = dob;
    data["email"] = email;
    data["height"] = height;
    if(maritalStatus != null) {
      data["maritalStatus"] = maritalStatus?.toJson();
    }
    if(profession != null) {
      data["profession"] = profession?.toJson();
    }
    if(qualification != null) {
      data["qualification"] = qualification?.toJson();
    }
    if(religion != null) {
      data["religion"] = religion?.toJson();
    }
    if(media != null) {
      data["media"] = media;
    }
    data["isPremium"] = isPremium;
    data["is_liked"] = isLiked;
    data["is_match"] = isMatched;
    data["distance"] = distance;
    return data;
  }
}

class Religion {
  String? id;
  String? createdAt;
  bool? isActive;
  String? name;
  String? updatedAt;

  Religion({this.id, this.createdAt, this.isActive, this.name, this.updatedAt});

  Religion.fromJson(Map<String, dynamic> json) {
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

class Qualification {
  String? id;
  String? createdAt;
  bool? isActive;
  String? name;
  String? updatedAt;

  Qualification({this.id, this.createdAt, this.isActive, this.name, this.updatedAt});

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

class Profession {
  String? id;
  String? createdAt;
  bool? isActive;
  String? name;
  String? updatedAt;

  Profession({this.id, this.createdAt, this.isActive, this.name, this.updatedAt});

  Profession.fromJson(Map<String, dynamic> json) {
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

class MaritalStatus {
  String? id;
  String? createdAt;
  bool? isActive;
  String? name;
  String? updatedAt;

  MaritalStatus({this.id, this.createdAt, this.isActive, this.name, this.updatedAt});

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

class ColorData {
  String? id;
  String? code;
  bool? isActive;

  ColorData({this.id, this.code, this.isActive});

  ColorData.fromJson(Map<String, dynamic> json) {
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
  String? type;
  List<dynamic>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json["type"];
    coordinates = json["coordinates"] == null ? null : List<dynamic>.from(json["coordinates"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["type"] = type;
    if(coordinates != null) {
      data["coordinates"] = coordinates;
    }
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

  Language({this.id, this.createdAt, this.isActive, this.name, this.updatedAt, this.code});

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

class Interests {
  String? id;
  String? createdAt;
  String? icon;
  bool? isActive;
  String? name;
  String? updatedAt;

  Interests({this.id, this.createdAt, this.icon, this.isActive, this.name, this.updatedAt});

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


