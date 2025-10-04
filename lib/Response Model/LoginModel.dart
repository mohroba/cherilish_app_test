class Data {
  User? user;
  String? token;

  Data({this.user, this.token});

  Data.fromJson(Map<String, dynamic> json) {
    user = json["user"] == null ? null : User.fromJson(json["user"]);
    token = json["token"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data["user"] = user?.toJson();
    }
    data["token"] = token;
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

class LoginModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  LoginModel(
      {this.status,
      this.success,
      this.statusText,
      this.message,
      this.data,
      this.exeTime});

  LoginModel.fromJson(Map<String, dynamic> json) {
    print("json is $json");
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

class Package {
  var discount;
  var profileAccessed;
  var msgSent;
  String? validityIn;
  bool? isActive;
  bool? isDeleted;
  dynamic coupon;
  String? id;
  var price;
  var validity;
  var msgCount;
  var accessibleProfiles;
  String? startDate;
  String? endDate;
  String? transactionId;
  String? user;
  String? subscription;
  bool? isPremium;
  var actualPrice;
  String? createdAt;
  String? updatedAt;
  int? v;

  Package(
      {this.discount,
      this.profileAccessed,
      this.msgSent,
      this.validityIn,
      this.isActive,
      this.isDeleted,
      this.coupon,
      this.id,
      this.price,
      this.validity,
      this.msgCount,
      this.accessibleProfiles,
      this.startDate,
      this.endDate,
      this.transactionId,
      this.user,
      this.subscription,
      this.isPremium,
      this.actualPrice,
      this.createdAt,
      this.updatedAt,
      this.v});

  Package.fromJson(Map<String, dynamic> json) {
    discount = json["discount"];
    profileAccessed = json["profileAccessed"];
    msgSent = json["msgSent"];
    validityIn = json["validity_In"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    coupon = json["coupon"];
    id = json["_id"];
    price = json["price"];
    validity = json["validity"];
    msgCount = json["msgCount"];
    accessibleProfiles = json["accessibleProfiles"];
    startDate = json["startDate"];
    endDate = json["endDate"];
    transactionId = json["transactionId"];
    user = json["user"];
    subscription = json["subscription"];
    isPremium = json["isPremium"];
    actualPrice = json["actual_price"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["discount"] = discount;
    data["profileAccessed"] = profileAccessed;
    data["msgSent"] = msgSent;
    data["validity_In"] = validityIn;
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["coupon"] = coupon;
    data["_id"] = id;
    data["price"] = price;
    data["validity"] = validity;
    data["msgCount"] = msgCount;
    data["accessibleProfiles"] = accessibleProfiles;
    data["startDate"] = startDate;
    data["endDate"] = endDate;
    data["transactionId"] = transactionId;
    data["user"] = user;
    data["subscription"] = subscription;
    data["isPremium"] = isPremium;
    data["actual_price"] = actualPrice;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}

class User {
  Location? location;
  String? profilePic;
  bool? isActive;
  String? type;
  String? country;
  List<String>? interests;
  List<String>? language;
  var lat;
  var long;
  Package? package;
  List<dynamic>? lookingFor;
  dynamic qualification;
  bool? isHideProfile;
  bool? isHideAlbum;
  bool? isVideoCall;
  bool? isPremium;
  bool? isShowLocation;
  bool? isHideAge;
  bool? isDeleted;
  bool? isPasswordVerify;
  bool? isOtpVerify;
  String? id;
  String? email;
  String? mobileNumber;
  String? createdAt;
  String? updatedAt;
  String? dialCode;
  String? firstName;
  String? lastName;
  String? dob;
  var age;
  String? color;
  String? profileType;
  String? deviceToken;
  String? removeReason;
  List<dynamic>? habits;
  String? gender;
  String? bio;
  String? maritalStatus;
  String? profession;
  String? religion;
  String? address;
  var height;

  User(
      {this.location,
      this.isPremium,
      this.bio,
      this.maritalStatus,
      this.profession,
      this.religion,
      this.address,
      this.height,
      this.profilePic,
      this.isActive,
      this.type,
      this.country,
      this.interests,
      this.language,
      this.lat,
      this.long,
      this.package,
      this.lookingFor,
      this.qualification,
      this.isHideProfile,
      this.isHideAlbum,
      this.isVideoCall,
      this.isShowLocation,
      this.isHideAge,
      this.isDeleted,
      this.isPasswordVerify,
      this.isOtpVerify,
      this.id,
      this.email,
      this.mobileNumber,
      this.createdAt,
      this.updatedAt,
      this.dialCode,
      this.firstName,
      this.lastName,
      this.dob,
      this.age,
      this.color,
      this.profileType,
      this.deviceToken,
      this.removeReason,
      this.habits,
      this.gender});

  User.fromJson(Map<String, dynamic> json) {
    location =
        json["location"] == null ? null : Location.fromJson(json["location"]);
    profilePic = json["profilePic"];
    isActive = json["isActive"];
    type = json["type"];
    isPremium = json["isPremium"];
    country = json["country"];
    interests =
        json["interests"] == null ? null : List<String>.from(json["interests"]);
    language =
        json["language"] == null ? null : List<String>.from(json["language"]);
    lat = json["lat"];
    long = json["long"];
    package =
        json["package"] == null ? null : Package.fromJson(json["package"]);
    lookingFor = json["lookingFor"] ?? [];
    qualification = json["qualification"];
    isHideProfile = json["isHideProfile"];
    isHideAlbum = json["isHideAlbum"];
    isVideoCall = json["isVideoCall"];
    isShowLocation = json["isShowLocation"];
    isHideAge = json["isHideAge"];
    isDeleted = json["isDeleted"];
    isPasswordVerify = json["isPasswordVerify"];
    isOtpVerify = json["isOtpVerify"];
    id = json["_id"];
    email = json["email"];
    mobileNumber = json["mobileNumber"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    dialCode = json["dialCode"];
    firstName = json["firstName"];
    lastName = json["lastName"];
    dob = json["dob"];
    age = json["age"];
    color = json["color"];
    profileType = json["profileType"];
    deviceToken = json["deviceToken"];
    removeReason = json["removeReason"];
    habits = json["habits"] ?? [];
    gender = json["gender"];
    maritalStatus = json["maritalStatus"];
    profession = json["profession"];
    religion = json["religion"];
    profileType = json["profileType"];
    age = json["age"];
    dob = json["dob"];
    email = json["email"];
    color = json["color"];
    address = json["address"];
    height = json["height"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (location != null) {
      data["location"] = location?.toJson();
    }
    data["profilePic"] = profilePic;
    data["isActive"] = isActive;
    data["type"] = type;
    data["country"] = country;
    if (interests != null) {
      data["interests"] = interests;
    }
    if (language != null) {
      data["language"] = language;
    }
    data["lat"] = lat;
    data["long"] = long;
    data["package"] = package;
    if (lookingFor != null) {
      data["lookingFor"] = lookingFor;
    }
    data["qualification"] = qualification;
    data["isHideProfile"] = isHideProfile;
    data["isHideAlbum"] = isHideAlbum;
    data["isVideoCall"] = isVideoCall;
    data["isShowLocation"] = isShowLocation;
    data["isHideAge"] = isHideAge;
    data["isDeleted"] = isDeleted;
    data["isPasswordVerify"] = isPasswordVerify;
    data["isOtpVerify"] = isOtpVerify;
    data["_id"] = id;
    data["email"] = email;
    data["mobileNumber"] = mobileNumber;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["dialCode"] = dialCode;
    data["firstName"] = firstName;
    data["lastName"] = lastName;
    data["dob"] = dob;
    data["age"] = age;
    data["color"] = color;
    data["profileType"] = profileType;
    data["deviceToken"] = deviceToken;
    data["removeReason"] = removeReason;
    if (habits != null) {
      data["habits"] = habits;
    }
    data["isPremium"] = isPremium;
    data["gender"] = gender;
    data["maritalStatus"] = maritalStatus;
    data["profession"] = profession;
    data["religion"] = religion;
    data["profileType"] = profileType;
    data["age"] = age;
    data["dob"] = dob;
    data["email"] = email;
    data["color"] = color;
    data["address"] = address;
    data["height"] = height;
    return data;
  }
}
