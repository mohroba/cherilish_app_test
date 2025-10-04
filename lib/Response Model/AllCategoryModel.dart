class AllCategoryModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  AllCategoryModel(
      {this.status,
      this.success,
      this.statusText,
      this.message,
      this.data,
      this.exeTime});

  AllCategoryModel.fromJson(Map<String, dynamic> json) {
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
  List<TagsList>? tagsList;
  List<GenderList>? genderList;
  List<ColorList>? colorList;
  List<MaritalList>? maritalList;
  List<LookingforList>? lookingforList;
  List<ReligionList>? religionList;
  List<QualificationList>? qualificationList;
  List<ProfessionList>? professionList;

  Data(
      {this.tagsList,
      this.genderList,
      this.colorList,
      this.maritalList,
      this.lookingforList,
      this.religionList,
      this.qualificationList,
      this.professionList});

  Data.fromJson(Map<String, dynamic> json) {
    tagsList = json["tags_list"] == null
        ? null
        : (json["tags_list"] as List).map((e) => TagsList.fromJson(e)).toList();
    genderList = json["gender_list"] == null
        ? null
        : (json["gender_list"] as List)
            .map((e) => GenderList.fromJson(e))
            .toList();
    colorList = json["color_list"] == null
        ? null
        : (json["color_list"] as List)
            .map((e) => ColorList.fromJson(e))
            .toList();
    maritalList = json["marital_list"] == null
        ? null
        : (json["marital_list"] as List)
            .map((e) => MaritalList.fromJson(e))
            .toList();
    lookingforList = json["lookingfor_list"] == null
        ? null
        : (json["lookingfor_list"] as List)
            .map((e) => LookingforList.fromJson(e))
            .toList();
    religionList = json["religion_list"] == null
        ? null
        : (json["religion_list"] as List)
            .map((e) => ReligionList.fromJson(e))
            .toList();
    qualificationList = json["qualification_list"] == null
        ? null
        : (json["qualification_list"] as List)
            .map((e) => QualificationList.fromJson(e))
            .toList();
    professionList = json["profession_list"] == null
        ? null
        : (json["profession_list"] as List)
            .map((e) => ProfessionList.fromJson(e))
            .toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (tagsList != null) {
      data["tags_list"] = tagsList?.map((e) => e.toJson()).toList();
    }
    if (genderList != null) {
      data["gender_list"] = genderList?.map((e) => e.toJson()).toList();
    }
    if (colorList != null) {
      data["color_list"] = colorList?.map((e) => e.toJson()).toList();
    }
    if (maritalList != null) {
      data["marital_list"] = maritalList?.map((e) => e.toJson()).toList();
    }
    if (lookingforList != null) {
      data["lookingfor_list"] =
          lookingforList?.map((e) => e.toJson()).toList();
    }
    if (religionList != null) {
      data["religion_list"] = religionList?.map((e) => e.toJson()).toList();
    }
    if (qualificationList != null) {
      data["qualification_list"] =
          qualificationList?.map((e) => e.toJson()).toList();
    }
    if (professionList != null) {
      data["profession_list"] =
          professionList?.map((e) => e.toJson()).toList();
    }
    return data;
  }
}

class ProfessionList {
  String? name;
  bool? isActive;
  String? id;
  String? createdAt;
  String? updatedAt;

  ProfessionList(
      {this.name, this.isActive, this.id, this.createdAt, this.updatedAt});

  ProfessionList.fromJson(Map<String, dynamic> json) {
    name = json["name"];
    isActive = json["isActive"];
    id = json["_id"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["name"] = name;
    data["isActive"] = isActive;
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}

class QualificationList {
  String? name;
  bool? isActive;
  String? id;
  String? createdAt;
  String? updatedAt;

  QualificationList(
      {this.name, this.isActive, this.id, this.createdAt, this.updatedAt});

  QualificationList.fromJson(Map<String, dynamic> json) {
    name = json["name"];
    isActive = json["isActive"];
    id = json["_id"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["name"] = name;
    data["isActive"] = isActive;
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}

class ReligionList {
  String? name;
  bool? isActive;
  String? id;
  String? createdAt;
  String? updatedAt;

  ReligionList(
      {this.name, this.isActive, this.id, this.createdAt, this.updatedAt});

  ReligionList.fromJson(Map<String, dynamic> json) {
    name = json["name"];
    isActive = json["isActive"];
    id = json["_id"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["name"] = name;
    data["isActive"] = isActive;
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}

class LookingforList {
  String? name;
  bool? isActive;
  String? id;
  String? createdAt;
  String? updatedAt;

  LookingforList(
      {this.name, this.isActive, this.id, this.createdAt, this.updatedAt});

  LookingforList.fromJson(Map<String, dynamic> json) {
    name = json["name"];
    isActive = json["isActive"];
    id = json["_id"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["name"] = name;
    data["isActive"] = isActive;
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}

class MaritalList {
  String? name;
  bool? isActive;
  String? id;

  MaritalList({this.name, this.isActive, this.id});

  MaritalList.fromJson(Map<String, dynamic> json) {
    name = json["name"];
    isActive = json["isActive"];
    id = json["_id"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["name"] = name;
    data["isActive"] = isActive;
    data["_id"] = id;
    return data;
  }
}

class ColorList {
  String? id;
  String? code;
  bool? isActive;

  ColorList({this.id, this.code, this.isActive});

  ColorList.fromJson(Map<String, dynamic> json) {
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

class GenderList {
  String? name;
  bool? isActive;
  String? id;
  String? createdAt;
  String? updatedAt;

  GenderList(
      {this.name, this.isActive, this.id, this.createdAt, this.updatedAt});

  GenderList.fromJson(Map<String, dynamic> json) {
    name = json["name"];
    isActive = json["isActive"];
    id = json["_id"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["name"] = name;
    data["isActive"] = isActive;
    data["_id"] = id;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}

class TagsList {
  bool? isActive;
  bool? isDeleted;
  String? id;
  String? title;
  String? createdAt;
  String? updatedAt;

  TagsList(
      {this.isActive,
      this.isDeleted,
      this.id,
      this.title,
      this.createdAt,
      this.updatedAt});

  TagsList.fromJson(Map<String, dynamic> json) {
    isActive = json["isActive"];
    isDeleted = json["isDeleted"];
    id = json["_id"];
    title = json["title"];
    createdAt = json["createdAt"];
    updatedAt = json["updatedAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["isActive"] = isActive;
    data["isDeleted"] = isDeleted;
    data["_id"] = id;
    data["title"] = title;
    data["createdAt"] = createdAt;
    data["updatedAt"] = updatedAt;
    return data;
  }
}
