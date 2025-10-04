
class NotificationListModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  NotificationListModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  NotificationListModel.fromJson(Map<String, dynamic> json) {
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
  List<Docs>? docs;
  int? totalDocs;
  int? limit;
  int? page;
  int? totalPages;
  int? pagingCounter;
  bool? hasPrevPage;
  bool? hasNextPage;
  dynamic prevPage;
  int? nextPage;

  Data({this.docs, this.totalDocs, this.limit, this.page, this.totalPages, this.pagingCounter, this.hasPrevPage, this.hasNextPage, this.prevPage, this.nextPage});

  Data.fromJson(Map<String, dynamic> json) {
    docs = json["docs"] == null ? null : (json["docs"] as List).map((e) => Docs.fromJson(e)).toList();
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
    if(docs != null) {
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
  String? type;
  String? notificationType;
  String? image;
  bool? allUser;
  bool? isRead;
  CreatedBy? createdBy;
  String? title;
  String? message;
  int? v;
  String? createdAt;
  String? updatedAt;

  Docs({this.id,this.notificationType, this.type, this.image, this.allUser, this.isRead, this.createdBy, this.title, this.message, this.v, this.createdAt, this.updatedAt});

  Docs.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    type = json["type"];
    image = json["image"];
    notificationType = json["notificationType"];
    allUser = json["allUser"];
    isRead = json["is_read"];
    createdBy = json["created_by"] == null ? null : CreatedBy.fromJson(json["created_by"]);
    title = json["title"];
    message = json["message"];
    v = json["__v"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["type"] = type;
    data["image"] = image;
    data["allUser"] = allUser;
    data["is_read"] = isRead;
    data["notificationType"] = notificationType;
    if(createdBy != null) {
      data["created_by"] = createdBy?.toJson();
    }
    data["title"] = title;
    data["message"] = message;
    data["__v"] = v;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}

class CreatedBy {
  String? id;
  String? profilePic;

  CreatedBy({this.id, this.profilePic});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    profilePic = json["profilePic"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data["profilePic"] = profilePic;
    return data;
  }
}