class ColorData1 {
  String? id;
  String? code;
  bool? isActive;

  ColorData1({this.id, this.code, this.isActive});

  ColorData1.fromJson(Map<String, dynamic> json) {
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
  List<Docs>? docs;
  var totalDocs;
  var limit;
  var page;
  var totalPages;
  var pagingCounter;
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
  String? profilePic;
  bool? isActive;
  String? type;
  dynamic country;
  List<Interests>? interests;
  List<Language>? language;
  var lat;
  var long;
  String? package;
  Qualification? qualification;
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
  List? lookingFor;
  String? bio;
  MaritalStatus? maritalStatus;
  Profession? profession;
  Religion? religion;
  ProfileType? profileType;
  var age;
  String? dob;
  String? email;
  ColorData1? color;
  String? loginType;
  String? address;
  var height;
  List<String>? media;
  bool? isLiked;
  dynamic distance;
  bool? remoteLike;

  Docs(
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
      this.qualification,
      this.isHideProfile,
      this.isHideAlbum,
      this.isVideoCall,
      this.isShowLocation,
      this.isHideAge,
      this.isDeleted,
      this.mobileNumber,
      this.dialCode,
      this.createdAt,
      this.updatedAt,
      this.location,
      this.firstName,
      this.gender,
      this.lastName,
      this.lookingFor,
      this.bio,
      this.maritalStatus,
      this.profession,
      this.religion,
      this.profileType,
      this.age,
      this.dob,
      this.email,
      this.color,
      this.loginType,
      // this.socialType,
      this.address,
      this.height,
      this.isLiked,
      this.media,
      this.distance,
      this.remoteLike});

  Docs.fromJson(Map<String, dynamic> json) {
    print("json looking for ${json["lookingFor"]}");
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
    qualification = json["qualification"] == null
        ? null
        : Qualification.fromJson(json["qualification"]);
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
    location =
        json["location"] == null ? null : Location.fromJson(json["location"]);
    firstName = json["firstName"];
    gender = json["gender"] == null ? null : Gender.fromJson(json["gender"]);
    lastName = json["lastName"];
    if (json["lookingFor"] is String) {
      lookingFor = [];
      lookingFor?.add(json["lookingFor"]);
    } else {
      lookingFor = json["lookingFor"] ?? [];
    }
    bio = json["bio"];
    maritalStatus = json["maritalStatus"] == null
        ? null
        : MaritalStatus.fromJson(json["maritalStatus"]);
    profession = json["profession"] == null
        ? null
        : Profession.fromJson(json["profession"]);
    religion =
        json["religion"] == null ? null : Religion.fromJson(json["religion"]);
    profileType = json["profileType"] == null
        ? null
        : ProfileType.fromJson(json["profileType"]);
    age = json["age"];
    dob = json["dob"];
    email = json["email"];
    color = json["color"] == null ? null : ColorData1.fromJson(json["color"]);
    loginType = json["loginType"];
    // socialType = json["socialType"] ?? [];
    address = json["address"];
    height = json["height"];
    media = json["media"] == null ? null : List<String>.from(json["media"]);
    distance = json["distance"];
    isLiked = json["is_liked"];
    remoteLike = json["remote_like"];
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
    if (qualification != null) {
      data["qualification"] = qualification?.toJson();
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
    if (location != null) {
      data["location"] = location?.toJson();
    }
    data["firstName"] = firstName;
    if (gender != null) {
      data["gender"] = gender?.toJson();
    }
    data["lastName"] = lastName;
    data["lookingFor"] = lookingFor;
    data["bio"] = bio;
    if (maritalStatus != null) {
      data["maritalStatus"] = maritalStatus?.toJson();
    }
    if (profession != null) {
      data["profession"] = profession?.toJson();
    }
    if (religion != null) {
      data["religion"] = religion?.toJson();
    }
    if (profileType != null) {
      data["profileType"] = profileType?.toJson();
    }
    data["age"] = age;
    data["dob"] = dob;
    data["email"] = email;
    if (color != null) {
      data["color"] = color?.toJson();
    }
    data["loginType"] = loginType;
    // if (socialType != null) {
    //   _data["socialType"] = socialType;
    // }
    data["address"] = address;
    data["height"] = height;
    if (media != null) {
      data["media"] = media;
    }
    data["distance"] = distance;
    data["is_liked"] = isLiked;
    data["remote_like"] = remoteLike;
    return data;
  }
}



class AnimationModel{
  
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
  bool? isActive;
  String? name;

  MaritalStatus({this.id, this.isActive, this.name});

  MaritalStatus.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    isActive = json["isActive"];
    name = json["name"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["isActive"] = isActive;
    data["name"] = name;
    return data;
  }
}

class Profession {
  String? id;
  String? createdAt;
  bool? isActive;
  String? name;
  String? updatedAt;

  Profession(
      {this.id, this.createdAt, this.isActive, this.name, this.updatedAt});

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

class UsersListModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  UsersListModel(
      {this.status,
      this.success,
      this.statusText,
      this.message,
      this.data,
      this.exeTime});

  UsersListModel.fromJson(Map<String, dynamic> json) {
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

    data["exeTime"] = exeTime;
    return data;
  }
}
