/*

class LookingForDataModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  LookingForDataModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  LookingForDataModel.fromJson(Map<String, dynamic> json) {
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
  dynamic profilePic;
  bool? isActive;
  String? type;
  dynamic country;
  List<dynamic>? interests;
  List<dynamic>? language;
  int? lat;
  int? long;
  dynamic package;
  List<dynamic>? lookingFor;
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
  List<dynamic>? qualification;

  Data({this.id, this.profilePic, this.isActive, this.type, this.country, this.interests, this.language, this.lat, this.long, this.package, this.lookingFor, this.isHideProfile, this.isHideAlbum, this.isVideoCall, this.isShowLocation, this.isHideAge, this.isDeleted, this.mobileNumber, this.dialCode, this.createdAt, this.updatedAt, this.qualification});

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
    lookingFor = json["lookingFor"] ?? [];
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
    qualification = json["qualification"] ?? [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["_id"] = id;
    _data["profilePic"] = profilePic;
    _data["isActive"] = isActive;
    _data["type"] = type;
    _data["country"] = country;
    if(interests != null) {
      _data["interests"] = interests;
    }
    if(language != null) {
      _data["language"] = language;
    }
    _data["lat"] = lat;
    _data["long"] = long;
    _data["package"] = package;
    if(lookingFor != null) {
      _data["lookingFor"] = lookingFor;
    }
    _data["isHideProfile"] = isHideProfile;
    _data["isHideAlbum"] = isHideAlbum;
    _data["isVideoCall"] = isVideoCall;
    _data["isShowLocation"] = isShowLocation;
    _data["isHideAge"] = isHideAge;
    _data["isDeleted"] = isDeleted;
    _data["mobileNumber"] = mobileNumber;
    _data["dialCode"] = dialCode;
    _data["createdAt"] = createdAt;
    _data["updatedAt"] = updatedAt;
    if(qualification != null) {
      _data["qualification"] = qualification;
    }
    return _data;
  }
}*/


//
// class LookingForDataModel {
//   int? status;
//   bool? success;
//   String? statusText;
//   String? message;
//   Data? data;
//   int? exeTime;
//
//   LookingForDataModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});
//
//   LookingForDataModel.fromJson(Map<String, dynamic> json) {
//     status = json["status"];
//     success = json["success"];
//     statusText = json["statusText"];
//     message = json["message"];
//     data = json["data"] == null ? null : Data.fromJson(json["data"]);
//     exeTime = json["exeTime"];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["status"] = status;
//     _data["success"] = success;
//     _data["statusText"] = statusText;
//     _data["message"] = message;
//     if(data != null) {
//       _data["data"] = data?.toJson();
//     }
//     _data["exeTime"] = exeTime;
//     return _data;
//   }
// }
//
// class Data {
//   String? id;
//   dynamic profilePic;
//   bool? isActive;
//   String? type;
//   dynamic country;
//   List<dynamic>? interests;
//   List<dynamic>? language;
//   int? lat;
//   int? long;
//   dynamic package;
//   bool? isHideProfile;
//   bool? isHideAlbum;
//   bool? isVideoCall;
//   bool? isShowLocation;
//   bool? isHideAge;
//   bool? isDeleted;
//   dynamic socialId;
//   String? loginType;
//   List<dynamic>? socialType;
//   String? mobileNumber;
//   String? dialCode;
//   String? createdAt;
//   String? updatedAt;
//   Location? location;
//   String? firstName;
//   Gender? gender;
//   String? lastName;
//   LookingFor? lookingFor;
//   List<dynamic>? qualification;
//
//   Data({this.id, this.profilePic, this.isActive, this.type, this.country, this.interests, this.language, this.lat, this.long, this.package, this.isHideProfile, this.isHideAlbum, this.isVideoCall, this.isShowLocation, this.isHideAge, this.isDeleted, this.socialId, this.loginType, this.socialType, this.mobileNumber, this.dialCode, this.createdAt, this.updatedAt, this.location, this.firstName, this.gender, this.lastName, this.lookingFor, this.qualification});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     id = json["_id"];
//     profilePic = json["profilePic"];
//     isActive = json["isActive"];
//     type = json["type"];
//     country = json["country"];
//     interests = json["interests"] ?? [];
//     language = json["language"] ?? [];
//     lat = json["lat"];
//     long = json["long"];
//     package = json["package"];
//     isHideProfile = json["isHideProfile"];
//     isHideAlbum = json["isHideAlbum"];
//     isVideoCall = json["isVideoCall"];
//     isShowLocation = json["isShowLocation"];
//     isHideAge = json["isHideAge"];
//     isDeleted = json["isDeleted"];
//     socialId = json["socialId"];
//     loginType = json["loginType"];
//     socialType = json["socialType"] ?? [];
//     mobileNumber = json["mobileNumber"];
//     dialCode = json["dialCode"];
//     createdAt = json["createdAt"];
//     updatedAt = json["updatedAt"];
//     location = json["location"] == null ? null : Location.fromJson(json["location"]);
//     firstName = json["firstName"];
//     gender = json["gender"] == null ? null : Gender.fromJson(json["gender"]);
//     lastName = json["lastName"];
//     lookingFor = json["lookingFor"] == null ? null : LookingFor.fromJson(json["lookingFor"]);
//     qualification = json["qualification"] ?? [];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["_id"] = id;
//     _data["profilePic"] = profilePic;
//     _data["isActive"] = isActive;
//     _data["type"] = type;
//     _data["country"] = country;
//     if(interests != null) {
//       _data["interests"] = interests;
//     }
//     if(language != null) {
//       _data["language"] = language;
//     }
//     _data["lat"] = lat;
//     _data["long"] = long;
//     _data["package"] = package;
//     _data["isHideProfile"] = isHideProfile;
//     _data["isHideAlbum"] = isHideAlbum;
//     _data["isVideoCall"] = isVideoCall;
//     _data["isShowLocation"] = isShowLocation;
//     _data["isHideAge"] = isHideAge;
//     _data["isDeleted"] = isDeleted;
//     _data["socialId"] = socialId;
//     _data["loginType"] = loginType;
//     if(socialType != null) {
//       _data["socialType"] = socialType;
//     }
//     _data["mobileNumber"] = mobileNumber;
//     _data["dialCode"] = dialCode;
//     _data["createdAt"] = createdAt;
//     _data["updatedAt"] = updatedAt;
//     if(location != null) {
//       _data["location"] = location?.toJson();
//     }
//     _data["firstName"] = firstName;
//     if(gender != null) {
//       _data["gender"] = gender?.toJson();
//     }
//     _data["lastName"] = lastName;
//     if(lookingFor != null) {
//       _data["lookingFor"] = lookingFor?.toJson();
//     }
//     if(qualification != null) {
//       _data["qualification"] = qualification;
//     }
//     return _data;
//   }
// }
//
// class LookingFor {
//   String? id;
//   bool? isActive;
//   String? name;
//   String? createdAt;
//   String? updatedAt;
//
//   LookingFor({this.id, this.isActive, this.name, this.createdAt, this.updatedAt});
//
//   LookingFor.fromJson(Map<String, dynamic> json) {
//     id = json["_id"];
//     isActive = json["isActive"];
//     name = json["name"];
//     createdAt = json["createdAt"];
//     updatedAt = json["updatedAt"];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["_id"] = id;
//     _data["isActive"] = isActive;
//     _data["name"] = name;
//     _data["createdAt"] = createdAt;
//     _data["updatedAt"] = updatedAt;
//     return _data;
//   }
// }
//
// class Gender {
//   String? id;
//   bool? isActive;
//   String? name;
//   String? createdAt;
//   String? updatedAt;
//
//   Gender({this.id, this.isActive, this.name, this.createdAt, this.updatedAt});
//
//   Gender.fromJson(Map<String, dynamic> json) {
//     id = json["_id"];
//     isActive = json["isActive"];
//     name = json["name"];
//     createdAt = json["createdAt"];
//     updatedAt = json["updatedAt"];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["_id"] = id;
//     _data["isActive"] = isActive;
//     _data["name"] = name;
//     _data["createdAt"] = createdAt;
//     _data["updatedAt"] = updatedAt;
//     return _data;
//   }
// }
//
// class Location {
//   Location();
//
//   Location.fromJson(Map<String, dynamic> json) {
//
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//
//     return _data;
//   }
// }





class LookingForDataModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  LookingForDataModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  LookingForDataModel.fromJson(Map<String, dynamic> json) {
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
  List<String>? language;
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
  List<Qualification>? qualification;
  Religion? religion;

  Data({this.id, this.profilePic, this.isActive, this.type, this.country, this.interests, this.language, this.lat, this.long, this.package, this.isHideProfile, this.isHideAlbum, this.isVideoCall, this.isShowLocation, this.isHideAge, this.isDeleted, this.socialId, this.loginType, this.socialType, this.mobileNumber, this.dialCode, this.createdAt, this.updatedAt, this.location, this.firstName, this.gender, this.lastName, this.profileType, this.lookingFor, this.address, this.age, this.bio, this.color, this.dob, this.email, this.height, this.maritalStatus, this.profession, this.qualification, this.religion});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    profilePic = json["profilePic"];
    isActive = json["isActive"];
    type = json["type"];
    country = json["country"];
    interests = json["interests"] == null ? null : (json["interests"] as List).map((e) => Interests.fromJson(e)).toList();
    language = json["language"] == null ? null : List<String>.from(json["language"]);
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
    qualification = json["qualification"] == null ? null : (json["qualification"] as List).map((e) => Qualification.fromJson(e)).toList();
    religion = json["religion"] == null ? null : Religion.fromJson(json["religion"]);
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
      data["language"] = language;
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
      data["qualification"] = qualification?.map((e) => e.toJson()).toList();
    }
    if(religion != null) {
      data["religion"] = religion?.toJson();
    }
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