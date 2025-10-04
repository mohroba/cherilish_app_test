class GetOwnProfileModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  GetOwnProfileModel(
      {this.status,
        this.success,
        this.statusText,
        this.message,
        this.data,
        this.exeTime});

  GetOwnProfileModel.fromJson(Map<String, dynamic> json) {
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
  List<InterestsData>? interests;
  List<Language>? language;
  var lat;
  var long;
  Package? package;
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
  bool? isAgent;
  LookingFor? lookingFor;
  String? bio;
  MaritalStatus? maritalStatus;
  Profession? profession;
  Religion? religion;
  ProfileType? profileType;
  var age;
  String? dob;
  String? email;
  ResColorData? color;
  String? loginType;
  List<dynamic>? socialType;
  String? address;
  var height;
  List<String>? media;
  var weight;
  String? weightUnit;
  String? heightUnit;

  Data(
      {this.id,
        this.height,
        this.address,
        this.profilePic,
        this.isActive,
        this.type,
        this.country,
        this.interests,
        this.language,
        this.lat,
        this.isAgent,
        this.long,
        this.media,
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
        this.socialType,this.heightUnit,this.weightUnit,this.weight});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    profilePic = json["profilePic"];
    isActive = json["isActive"];
    type = json["type"];
    country = json["country"];
    interests = json["interests"] == null
        ? null
        : (json["interests"] as List)
        .map((e) => InterestsData.fromJson(e))
        .toList();
    language = json["language"] == null
        ? null
        : (json["language"] as List).map((e) => Language.fromJson(e)).toList();
    lat = json["lat"];
    long = json["long"];
    package =
    json["package"] == null ? null : Package.fromJson(json["package"]);
    qualification = json["qualification"] == null
        ? null
        : Qualification.fromJson(json["qualification"]);

    isHideProfile = json["isHideProfile"];
    isHideAlbum = json["isHideAlbum"];
    isAgent = json["isAgent"];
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
    lookingFor = json["lookingFor"] == null
        ? null
        : LookingFor.fromJson(json["lookingFor"]);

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
    color = json["color"] == null ? null : ResColorData.fromJson(json["color"]);
    loginType = json["loginType"];
    socialType = json["socialType"] ?? [];
    address = json["address"];
    height = json["height"];
    weight = json["weight"];
    weightUnit = json["weightUnit"];
    heightUnit = json["heightUnit"];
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
    if (package != null) {
      data["package"] = package?.toJson();
    }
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
    data["isAgent"] = isAgent;
    if (location != null) {
      data["location"] = location?.toJson();
    }
    data["firstName"] = firstName;
    if (gender != null) {
      data["gender"] = gender?.toJson();
    }
    data["lastName"] = lastName;
    if (lookingFor != null) {
      data["lookingFor"] = lookingFor?.toJson();
    }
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
    if (socialType != null) {
      data["socialType"] = socialType;
    }

    data["address"] = address;
    data["height"] = height;
    data["heightUnit"] = heightUnit;
    data["weight"] = weight;
    data["weightUnit"] = weightUnit;
    if (media != null) {
      data["media"] = media;
    }
    return data;
  }
}

class ResColorData {
  String? id;
  String? code;
  bool? isActive;

  ResColorData({this.id, this.code, this.isActive});

  ResColorData.fromJson(Map<String, dynamic> json) {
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

class LookingFor {
  String? id;
  bool? isActive;
  String? name;
  String? createdAt;
  String? updatedAt;

  LookingFor(
      {this.id, this.isActive, this.name, this.createdAt, this.updatedAt});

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

class Package {
  String? id;
  String? validityIn;
  bool? isActive;
  bool? isDeleted;
  String? transactionId;
  String? user;
  Subscription? subscription;
  bool? isPremium;
  String? startDate;
  String? endDate;
  var price;
  var validity;
  var msgCount;
  var accessibleProfiles;
  String? createdAt;
  String? updatedAt;
  int? v;

  Package(
      {this.id,
        this.validityIn,
        this.isActive,
        this.isDeleted,
        this.transactionId,
        this.user,
        this.subscription,
        this.isPremium,
        this.startDate,
        this.endDate,
        this.price,
        this.validity,
        this.msgCount,
        this.accessibleProfiles,
        this.createdAt,
        this.updatedAt,
        this.v});

  Package.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    validityIn = json["validity_In"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    transactionId = json["transactionId"];
    user = json["user"];
    subscription = json["subscription"] == null
        ? null
        : Subscription.fromJson(json["subscription"]);
    isPremium = json["isPremium"];
    startDate = json["startDate"];
    endDate = json["endDate"];
    price = json["price"];
    validity = json["validity"];
    msgCount = json["msgCount"];
    accessibleProfiles = json["accessibleProfiles"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["validity_In"] = validityIn;
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["transactionId"] = transactionId;
    data["user"] = user;
    if (subscription != null) {
      data["subscription"] = subscription?.toJson();
    }
    data["isPremium"] = isPremium;
    data["startDate"] = startDate;
    data["endDate"] = endDate;
    data["price"] = price;
    data["validity"] = validity;
    data["msgCount"] = msgCount;
    data["accessibleProfiles"] = accessibleProfiles;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}

class Subscription {
  String? id;
  String? validityIn;
  bool? isActive;
  bool? isDeleted;
  bool? isMsgAllowed;
  bool? type;
  String? title;
  String? slug;
  var price;
  var validity;
  String? description;
  var msgCount;
  var accessibleProfiles;
  String? createdAt;
  String? updatedAt;
  int? v;

  Subscription(
      {this.id,
        this.validityIn,
        this.isActive,
        this.isDeleted,
        this.isMsgAllowed,
        this.type,
        this.title,
        this.slug,
        this.price,
        this.validity,
        this.description,
        this.msgCount,
        this.accessibleProfiles,
        this.createdAt,
        this.updatedAt,
        this.v});

  Subscription.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    validityIn = json["validity_In"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    isMsgAllowed = json["isMsgAllowed"];
    type = json["type"];
    title = json["title"];
    slug = json["slug"];
    price = json["price"];
    validity = json["validity"];
    description = json["description"];
    msgCount = json["msgCount"];
    accessibleProfiles = json["accessibleProfiles"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["validity_In"] = validityIn;
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["isMsgAllowed"] = isMsgAllowed;
    data["type"] = type;
    data["title"] = title;
    data["slug"] = slug;
    data["price"] = price;
    data["validity"] = validity;
    data["description"] = description;
    data["msgCount"] = msgCount;
    data["accessibleProfiles"] = accessibleProfiles;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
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

class InterestsData {
  String? id;
  String? createdAt;
  String? icon;
  bool? isActive;
  String? name;
  String? updatedAt;

  InterestsData(
      {this.id,
        this.createdAt,
        this.icon,
        this.isActive,
        this.name,
        this.updatedAt});

  InterestsData.fromJson(Map<String, dynamic> json) {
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
