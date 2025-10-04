// To parse this JSON data, do
//
//     final chatHistoryModel = chatHistoryModelFromJson(jsonString);

import 'dart:convert';

ChatHistoryModel chatHistoryModelFromJson(String str) => ChatHistoryModel.fromJson(json.decode(str));

String chatHistoryModelToJson(ChatHistoryModel data) => json.encode(data.toJson());

class ChatHistoryModel {
  String? id;
  String? message;
  dynamic url;
  String? messageType;
  SenderId? senderId;
  ReceiverId? receiverId;
  String? createdAt;
  String? updatedAt;
  var v;

  ChatHistoryModel({
    this.id,
    this.message,
    this.url,
    this.messageType,
    this.senderId,
    this.receiverId,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory ChatHistoryModel.fromJson(Map<String, dynamic> json) => ChatHistoryModel(
    id: json["_id"],
    message: json["message"],
    url: json["url"],
    messageType: json["message_type"],
    senderId: json["sender_id"] == null ? null : SenderId.fromJson(json["sender_id"]),
    receiverId: json["receiver_id"] == null ? null : ReceiverId.fromJson(json["receiver_id"]),
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "message": message,
    "url": url,
    "message_type": messageType,
    "sender_id": senderId?.toJson(),
    "receiver_id": receiverId?.toJson(),
    "created_at": createdAt,
    "updated_at": updatedAt,
    "__v": v,
  };
}

class ReceiverId {
  String? id;
  dynamic profilePic;
  bool? isActive;
  String? type;
  dynamic country;
  List<dynamic>? interests;
  List<dynamic>? language;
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
  ReceiverIdLocation? location;
  String? password;
  String? firstName;
  String? gender;
  String? lastName;
  List<dynamic> lookingFor=[];

  ReceiverId({
    this.id,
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
    this.firstName,
    this.gender,
    this.lastName,
    this.lookingFor=const [],
  });

   ReceiverId.fromJson(Map<String, dynamic> json) {
    if(json["lookingFor"] is String){
      lookingFor.add(json["lookingFor"]);
    }else{
      lookingFor=json['lookingFor'];
    }
  
    id= json["_id"];
    profilePic= json["profilePic"];
    isActive= json["isActive"];
    type= json["type"];
    country= json["country"];
    interests= json["interests"] == null ? [] : List<dynamic>.from(json["interests"]!.map((x) => x));
    language= json["language"] == null ? [] : List<dynamic>.from(json["language"]!.map((x) => x));
    lat= json["lat"];
    long= json["long"];
    package= json["package"];
    isHideProfile= json["isHideProfile"];
    isHideAlbum= json["isHideAlbum"];
    isVideoCall= json["isVideoCall"];
    isShowLocation= json["isShowLocation"];
    isHideAge= json["isHideAge"];
    isDeleted= json["isDeleted"];
    isPasswordVerify= json["isPasswordVerify"];
    isOtpVerify= json["isOtpVerify"];
    socialId= json["socialId"];
    loginType= json["loginType"];
    socialType= json["socialType"] == null ? [] : List<dynamic>.from(json["socialType"]!.map((x) => x));
    mobileNumber= json["mobileNumber"];
    dialCode= json["dialCode"];
    deviceToken= json["deviceToken"];
    otp= json["otp"];
    createdAt= json["createdAt"];
    updatedAt= json["updatedAt"];
    v= json["__v"];
    location= json["location"] == null ? null : ReceiverIdLocation.fromJson(json["location"]);
    password= json["password"];
    firstName= json["firstName"];
    gender= json["gender"];
    lastName= json["lastName"];
    lookingFor=  lookingFor;
  
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "profilePic": profilePic,
    "isActive": isActive,
    "type": type,
    "country": country,
    "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
    "language": language == null ? [] : List<dynamic>.from(language!.map((x) => x)),
    "lat": lat,
    "long": long,
    "package": package,
    "isHideProfile": isHideProfile,
    "isHideAlbum": isHideAlbum,
    "isVideoCall": isVideoCall,
    "isShowLocation": isShowLocation,
    "isHideAge": isHideAge,
    "isDeleted": isDeleted,
    "isPasswordVerify": isPasswordVerify,
    "isOtpVerify": isOtpVerify,
    "socialId": socialId,
    "loginType": loginType,
    "socialType": socialType == null ? [] : List<dynamic>.from(socialType!.map((x) => x)),
    "mobileNumber": mobileNumber,
    "dialCode": dialCode,
    "deviceToken": deviceToken,
    "otp": otp,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "__v": v,
    "location": location?.toJson(),
    "password": password,
    "firstName": firstName,
    "gender": gender,
    "lastName": lastName,
    "lookingFor": lookingFor,
  };
}

class ReceiverIdLocation {
  ReceiverIdLocation();

  factory ReceiverIdLocation.fromJson(Map<String, dynamic> json) => ReceiverIdLocation(
  );

  Map<String, dynamic> toJson() => {
  };
}

class SenderId {
  String? id;
  String? profilePic;
  bool? isActive;
  String? type;
  dynamic country;
  List<String>? interests;
  List<String>? language;
  var lat;
  var long;
  String? package;
  String? qualification;
  bool? isHideProfile;
  bool? isHideAlbum;
  bool? isVideoCall;
  bool? isShowLocation;
  bool? isHideAge;
  bool? isDeleted;
  bool? isPasswordVerify;
  bool? isOtpVerify;
  String? mobileNumber;
  String? dialCode;
  String? deviceToken;
  var otp;
  String? createdAt;
  String? updatedAt;
  var v;
  SenderIdLocation? location;
  String? password;
  String? firstName;
  String? gender;
  String? lastName;
  List? lookingFor;
  String? bio;
  String? maritalStatus;
  String? profession;
  String? religion;
  String? profileType;
  var age;
  String? dob;
  String? email;
  String? color;
  String? loginType;
  List<dynamic>? socialType;
  String? address;
  var height;

  SenderId({
    this.id,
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
    this.isPasswordVerify,
    this.isOtpVerify,
    this.mobileNumber,
    this.dialCode,
    this.deviceToken,
    this.otp,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.location,
    this.password,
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
    this.socialType,
    this.address,
    this.height,
  });

  factory SenderId.fromJson(Map<String, dynamic> json) => SenderId(
    id: json["_id"],
    profilePic: json["profilePic"],
    isActive: json["isActive"],
    type: json["type"],
    country: json["country"],
    interests: json["interests"] == null ? [] : List<String>.from(json["interests"]!.map((x) => x)),
    language: json["language"] == null ? [] : List<String>.from(json["language"]!.map((x) => x)),
    lat: json["lat"]?.toDouble(),
    long: json["long"]?.toDouble(),
    package: json["package"],
    qualification: json["qualification"],
    isHideProfile: json["isHideProfile"],
    isHideAlbum: json["isHideAlbum"],
    isVideoCall: json["isVideoCall"],
    isShowLocation: json["isShowLocation"],
    isHideAge: json["isHideAge"],
    isDeleted: json["isDeleted"],
    isPasswordVerify: json["isPasswordVerify"],
    isOtpVerify: json["isOtpVerify"],
    mobileNumber: json["mobileNumber"],
    dialCode: json["dialCode"],
    deviceToken: json["deviceToken"],
    otp: json["otp"],
    createdAt: json["createdAt"],
    updatedAt: json["updatedAt"],
    v: json["__v"],
    location: json["location"] == null ? null : SenderIdLocation.fromJson(json["location"]),
    password: json["password"],
    firstName: json["firstName"],
    gender: json["gender"],
    lastName: json["lastName"],
    lookingFor: json["lookingFor"] ??[],
    bio: json["bio"],
    maritalStatus: json["maritalStatus"],
    profession: json["profession"],
    religion: json["religion"],
    profileType: json["profileType"],
    age: json["age"],
    dob: json["dob"],
    email: json["email"],
    color: json["color"],
    loginType: json["loginType"],
    socialType: json["socialType"] == null ? [] : List<dynamic>.from(json["socialType"]!.map((x) => x)),
    address: json["address"],
    height: json["height"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "profilePic": profilePic,
    "isActive": isActive,
    "type": type,
    "country": country,
    "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
    "language": language == null ? [] : List<dynamic>.from(language!.map((x) => x)),
    "lat": lat,
    "long": long,
    "package": package,
    "qualification": qualification,
    "isHideProfile": isHideProfile,
    "isHideAlbum": isHideAlbum,
    "isVideoCall": isVideoCall,
    "isShowLocation": isShowLocation,
    "isHideAge": isHideAge,
    "isDeleted": isDeleted,
    "isPasswordVerify": isPasswordVerify,
    "isOtpVerify": isOtpVerify,
    "mobileNumber": mobileNumber,
    "dialCode": dialCode,
    "deviceToken": deviceToken,
    "otp": otp,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "__v": v,
    "location": location?.toJson(),
    "password": password,
    "firstName": firstName,
    "gender": gender,
    "lastName": lastName,
    "lookingFor": lookingFor,
    "bio": bio,
    "maritalStatus": maritalStatus,
    "profession": profession,
    "religion": religion,
    "profileType": profileType,
    "age": age,
    "dob": dob,
    "email": email,
    "color": color,
    "loginType": loginType,
    "socialType": socialType == null ? [] : List<dynamic>.from(socialType!.map((x) => x)),
    "address": address,
    "height": height,
  };
}

class SenderIdLocation {
  String? type;
  List<double>? coordinates;

  SenderIdLocation({
    this.type,
    this.coordinates,
  });

  factory SenderIdLocation.fromJson(Map<String, dynamic> json) => SenderIdLocation(
    type: json["type"],
    coordinates: json["coordinates"] == null ? [] : List<double>.from(json["coordinates"]!.map((x) => x?.toDouble())),
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "coordinates": coordinates == null ? [] : List<dynamic>.from(coordinates!.map((x) => x)),
  };
}
