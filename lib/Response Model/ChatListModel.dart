/*


class ChatListModel {
  String? id;
  bool? isMatch;
  String? createdBy;
  bool? liked;
  String? user;
  String? status;
  String? createdAt;
  String? updatedAt;
  var v;
  var unreadCount;
  ChatUser? chatUser;
  ChatData? chatData;

  ChatListModel({this.id, this.isMatch, this.unreadCount, this.createdBy, this.liked, this.user, this.status, this.createdAt, this.updatedAt, this.v, this.chatUser, this.chatData});

  ChatListModel.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    isMatch = json["isMatch"];
    createdBy = json["created_by"];
    liked = json["liked"];
    user = json["user"];
    status = json["status"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
    unreadCount = json["unread_count"];
    chatUser = json["chat_user"] == null ? null : ChatUser.fromJson(json["chat_user"]);
    chatData = json["chat_data"] == null ? null : ChatData.fromJson(json["chat_data"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["isMatch"] = isMatch;
    data["created_by"] = createdBy;
    data["liked"] = liked;
    data["user"] = user;
    data["status"] = status;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["__v"] = v;
    data["unread_count"] = unreadCount;
    if(chatUser != null) {
      data["chat_user"] = chatUser?.toJson();
    }
    if(chatData != null) {
      data["chat_data"] = chatData?.toJson();
    }
    return data;
  }
}

class ChatData {
  String? id;
  String? message;
  dynamic url;
  String? messageType;
  String? senderId;
  String? receiverId;
  String? createdAt;
  String? updatedAt;
  var v;

  ChatData({this.id, this.message, this.url, this.messageType, this.senderId, this.receiverId, this.createdAt, this.updatedAt, this.v});

  ChatData.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    message = json["message"];
    url = json["url"];
    messageType = json["message_type"];
    senderId = json["sender_id"];
    receiverId = json["receiver_id"];
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
    v = json["__v"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["message"] = message;
    data["url"] = url;
    data["message_type"] = messageType;
    data["sender_id"] = senderId;
    data["receiver_id"] = receiverId;
    data["created_at"] = createdAt;
    data["updated_at"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}

class ChatUser {
  String? id;
  String? type;
  String? country;
  String? email;
  String? mobileNumber;
  bool? isActive;
  bool? isDeleted;
  String? createdAt;
  String? updatedAt;
  String? dialCode;
  String? firstName;
  String? lastName;
  String? dob;
  var age;
  String? color;
  String? profileType;
  String? profilePic;
  String? deviceToken;
  var lat;
  var long;
  String? package;
  String? removeReason;
  List<dynamic>? habits;
  String? gender;
  String? lookingFor;
  bool? isHideAge;
  String? bio;
  var height;
  String? loginType;
  List<dynamic>? socialType;

  ChatUser({this.id, this.type, this.country, this.email, this.mobileNumber, this.isActive, this.isDeleted, this.createdAt, this.updatedAt, this.dialCode, this.firstName, this.lastName, this.dob, this.age, this.color, this.profileType, this.profilePic, this.deviceToken, this.lat, this.long, this.package, this.removeReason, this.habits, this.gender, this.lookingFor, this.isHideAge, this.bio, this.height, this.loginType, this.socialType});

  ChatUser.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    type = json["type"];
    country = json["country"];
    email = json["email"];
    mobileNumber = json["mobileNumber"];
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    dialCode = json["dialCode"];
    firstName = json["firstName"];
    lastName = json["lastName"];
    dob = json["dob"];
    age = json["age"];
    color = json["color"];
    profileType = json["profileType"];
    profilePic = json["profilePic"];
    deviceToken = json["deviceToken"];
    lat = json["lat"];
    long = json["long"];
    package = json["package"];
    removeReason = json["removeReason"];
    habits = json["habits"] ?? [];
    gender = json["gender"];
    lookingFor = json["lookingFor"];
    isHideAge = json["isHideAge"];
    bio = json["bio"];
    height = json["height"];
    loginType = json["loginType"];
    socialType = json["socialType"] ?? [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["type"] = type;
    data["country"] = country;
    data["email"] = email;
    data["mobileNumber"] = mobileNumber;
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    data["dialCode"] = dialCode;
    data["firstName"] = firstName;
    data["lastName"] = lastName;
    data["dob"] = dob;
    data["age"] = age;
    data["color"] = color;
    data["profileType"] = profileType;
    data["profilePic"] = profilePic;
    data["deviceToken"] = deviceToken;
    data["lat"] = lat;
    data["long"] = long;
    data["package"] = package;
    data["removeReason"] = removeReason;
    if(habits != null) {
      data["habits"] = habits;
    }
    data["gender"] = gender;
    data["lookingFor"] = lookingFor;
    data["isHideAge"] = isHideAge;
    data["bio"] = bio;
    data["height"] = height;
    data["loginType"] = loginType;
    if(socialType != null) {
      data["socialType"] = socialType;
    }
    return data;
  }
}*/

class ChatData {
  String? id;
  String? message;
  dynamic url;
  String? messageType;
  List<dynamic>? clearChat;
  List<String>? readBy;
  String? senderId;
  String? receiverId;
  String? createdAt;
  String? updatedAt;
  String? v;

  ChatData(
      {this.id,
      this.message,
      this.url,
      this.messageType,
      this.clearChat,
      this.readBy,
      this.senderId,
      this.receiverId,
      this.createdAt,
      this.updatedAt,
      this.v});

  ChatData.fromJson(Map<String, dynamic> json) {
    id = json["_id"].toString();
    message = json["message"];
    url = json["url"];
    messageType = json["message_type"].toString();
    clearChat = json["clear_chat"] ?? [];
    readBy =
        json["read_by"] == null ? null : List<String>.from(json["read_by"]);
    senderId = json["sender_id"].toString();
    receiverId = json["receiver_id"].toString();
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
    v = json["__v"].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["message"] = message;
    data["url"] = url;
    data["message_type"] = messageType;
    if (clearChat != null) {
      data["clear_chat"] = clearChat;
    }
    if (readBy != null) {
      data["read_by"] = readBy;
    }
    data["sender_id"] = senderId;
    data["receiver_id"] = receiverId;
    data["created_at"] = createdAt;
    data["updated_at"] = updatedAt;
    data["__v"] = v;
    return data;
  }
}

class ChatListModel {
  String? id;
  String? chatId;
  String? timeStamp;
  String? firstParticipant;
  String? secondParticipant;
  String? createdAt;
  String? updatedAt;
  String? v;
  User? user;
  ChatData? chatData;
  String? unreadCount;
  LikeDoc? likeDoc;

  ChatListModel(
      {this.id,
      this.chatId,
      this.timeStamp,
      this.firstParticipant,
      this.secondParticipant,
      this.createdAt,
      this.updatedAt,
      this.v,
      this.user,
      this.likeDoc,
      this.chatData,
      this.unreadCount});

  ChatListModel.fromJson(Map<String, dynamic> json) {
    id = json["_id"].toString();
    chatId = json["chat_id"].toString();
    timeStamp = json["time_stamp"].toString();
    firstParticipant = json["first_participant"].toString();
    secondParticipant = json["second_participant"].toString();
    createdAt = json["created_at"].toString();
    updatedAt = json["updated_at"].toString();
    v = json["__v"].toString();
    user = json["user"] == null ? null : User.fromJson(json["user"]);
    chatData =
        json["chat_data"] == null ? null : ChatData.fromJson(json["chat_data"]);
    unreadCount = json["unread_count"].toString();
    likeDoc =
        json["like_doc"] == null ? null : LikeDoc.fromJson(json["like_doc"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["chat_id"] = chatId;
    data["time_stamp"] = timeStamp;
    data["first_participant"] = firstParticipant;
    data["second_participant"] = secondParticipant;
    data["created_at"] = createdAt;
    data["updated_at"] = updatedAt;
    data["__v"] = v;
    if (user != null) {
      data["user"] = user?.toJson();
    }
    if (chatData != null) {
      data["chat_data"] = chatData?.toJson();
    }
    if (likeDoc != null) {
      data["like_doc"] = likeDoc?.toJson();
    }
    data["unread_count"] = unreadCount;
    return data;
  }
}

class LikeDoc {
  String? id;
  bool? isMatch;

  LikeDoc({this.id, this.isMatch});

  LikeDoc.fromJson(Map<String, dynamic> json) {
    id = json["_id"].toString();
    isMatch = json["isMatch"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["isMatch"] = isMatch;
    return data;
  }
}

class Location {
  String? type;
  List<dynamic>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json["type"].toString();
    coordinates = json["coordinates"] == null
        ? null
        : List<double>.from(json["coordinates"]);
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

class User {
  String? id;
  String? profilePic;
  bool? isActive;
  String? type;
  String? country;
  List<String>? interests;
  List<String>? language;
  dynamic lat;
  dynamic long;
  String? package;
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
  bool? mailsent;
  bool? isAgent;
  String? mobileNumber;
  String? dialCode;
  String? deviceToken;
  dynamic otp;
  String? appSignatureId;
  String? createdAt;
  String? updatedAt;
  int? v;
  Location? location;
  String? password;
  var age;
  String? dob;
  String? firstName;
  String? gender;
  dynamic height;
  String? lastName;
  String? maritalStatus;
  String? religion;
  List lookingFor = [];
  String? address;
  String? bio;
  String? email;
  String? profession;
  String? qualification;
  String? heightUnit;
  String? local;
  String? weightUnit;
  String? voipToken;
  dynamic weight;
  String? deviceType;
  var swipeCount;

  User(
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
      this.mailsent,
      this.isAgent,
      this.mobileNumber,
      this.dialCode,
      this.deviceToken,
      this.otp,
      this.appSignatureId,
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
      // this.lookingFor,
      this.address,
      this.bio,
      this.email,
      this.profession,
      this.qualification,
      this.heightUnit,
      this.local,
      this.weightUnit,
      this.voipToken,
      this.weight,
      this.deviceType,
      this.swipeCount});

  User.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    profilePic = json["profilePic"];
    isActive = json["isActive"];
    type = json["type"];
    country = json["country"];
    interests =
        json["interests"] == null ? null : List<String>.from(json["interests"]);
    language =
        json["language"] == null ? null : List<String>.from(json["language"]);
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
    mailsent = json["mailsent"];
    isAgent = json["isAgent"];
    mobileNumber = json["mobileNumber"];
    dialCode = json["dialCode"];
    deviceToken = json["deviceToken"];
    otp = json["otp"];
    appSignatureId = json["appSignatureId"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
    v = json["__v"];
    location =
        json["location"] == null ? null : Location.fromJson(json["location"]);
    password = json["password"];
    age = json["age"];
    dob = json["dob"];
    firstName = json["firstName"];
    gender = json["gender"];
    height = json["height"];
    lastName = json["lastName"];
    maritalStatus = json["maritalStatus"];
    religion = json["religion"];
    try {
      if (json["lookingFor"] is String) {
        lookingFor.add(json["lookingFor"]);
      } else {
        lookingFor = json["lookingFor"];
      }
    } catch (e) {}
    // lookingFor = json["lookingFor"];
    address = json["address"];
    bio = json["bio"];
    email = json["email"];
    profession = json["profession"];
    qualification = json["qualification"];
    heightUnit = json["heightUnit"];
    local = json["local"];
    weightUnit = json["weightUnit"];
    voipToken = json["voipToken"];
    weight = json["weight"];
    deviceType = json["deviceType"];
    swipeCount = json["swipeCount"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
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
    data["mailsent"] = mailsent;
    data["isAgent"] = isAgent;
    data["mobileNumber"] = mobileNumber;
    data["dialCode"] = dialCode;
    data["deviceToken"] = deviceToken;
    data["otp"] = otp;
    data["appSignatureId"] = appSignatureId;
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
    data["gender"] = gender;
    data["height"] = height;
    data["lastName"] = lastName;
    data["maritalStatus"] = maritalStatus;
    data["religion"] = religion;
    data["lookingFor"] = lookingFor;
    data["address"] = address;
    data["bio"] = bio;
    data["email"] = email;
    data["profession"] = profession;
    data["qualification"] = qualification;
    data["heightUnit"] = heightUnit;
    data["local"] = local;
    data["weightUnit"] = weightUnit;
    data["voipToken"] = voipToken;
    data["weight"] = weight;
    data["deviceType"] = deviceType;
    data["swipeCount"] = swipeCount;
    return data;
  }
}
