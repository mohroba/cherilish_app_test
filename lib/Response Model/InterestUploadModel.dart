
class InterestUploadModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  InterestUploadModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  InterestUploadModel.fromJson(Map<String, dynamic> json) {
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
  bool? isDeleted;
  String? type;
  dynamic country;
  List<String>? interests;
  List<dynamic>? habits;
  var lat;
  var long;
  dynamic package;
  dynamic qualification;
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

  Data({this.id, this.profilePic, this.isActive, this.isDeleted, this.type, this.country, this.interests, this.habits, this.lat, this.long, this.package, this.qualification, this.mobileNumber, this.dialCode, this.createdAt, this.updatedAt, this.location, this.firstName, this.gender, this.lastName, this.profileType, this.lookingFor});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    profilePic = json["profilePic"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    type = json["type"];
    country = json["country"];
    interests = json["interests"] == null ? null : List<String>.from(json["interests"]);
    habits = json["habits"] ?? [];
    lat = json["lat"];
    long = json["long"];
    package = json["package"];
    qualification = json["qualification"];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["profilePic"] = profilePic;
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["type"] = type;
    data["country"] = country;
    if(interests != null) {
      data["interests"] = interests;
    }
    if(habits != null) {
      data["habits"] = habits;
    }
    data["lat"] = lat;
    data["long"] = long;
    data["package"] = package;
    data["qualification"] = qualification;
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
  Location();

  Location.fromJson(Map<String, dynamic> json);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    return data;
  }
}