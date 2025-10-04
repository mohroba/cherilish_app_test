import 'package:cherlish/utils/app_images.dart';

class NotificationStaticModel {
  String? img;
  String? name;
  String? time;
  String? dis;
  bool? isActive;

  NotificationStaticModel(
      {this.img, this.name, this.time, this.dis, this.isActive});

  NotificationStaticModel.fromJson(Map<String, dynamic> json) {
    img = json["img"];
    name = json["name"];
    time = json["time"];
    dis = json["dis"];
    isActive = json["isActive"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["img"] = img;
    data["name"] = name;
    data["time"] = time;
    data["dis"] = dis;
    data["isActive"] = isActive;
    return data;
  }
}

List<NotificationStaticModel> dataModel = [
  NotificationStaticModel(
      time: "2 min ago",
      isActive: true,
      name: "Abc",
      img: kTinder1,
      dis: "jdfhjdkfbndkb db kdsb d"),
  NotificationStaticModel(
      time: "12 min ago",
      isActive: true,
      name: "Xyz",
      img: kTinder2,
      dis: "dsvjkdjfvndfvbk dfj vbjdfk vb"),
  NotificationStaticModel(
      time: "23 min ago",
      isActive: false,
      name: "Text",
      img: kTinder3,
      dis: "sdvdfvdvdsvsdvsdvsd sdsdf"),
  NotificationStaticModel(
      time: "Yesterday",
      isActive: false,
      name: "Demo",
      img: kTinder4,
      dis: "dsvjkdjfvndfvbk dfj vbjdfk vb"),
  NotificationStaticModel(
      time: "2 min ago",
      isActive: true,
      name: "Abc",
      img: kTinder1,
      dis: "jdfhjdkfbndkb db kdsb d"),
  NotificationStaticModel(
      time: "12 min ago",
      isActive: true,
      name: "Xyz",
      img: kTinder2,
      dis: "dsvjkdjfvndfvbk dfj vbjdfk vb"),
  NotificationStaticModel(
      time: "23 min ago",
      isActive: false,
      name: "Text",
      img: kTinder3,
      dis: "sdvdfvdvdsvsdvsdvsd sdsdf"),
  NotificationStaticModel(
      time: "Yesterday",
      isActive: false,
      name: "Demo",
      img: kTinder4,
      dis: "dsvjkdjfvndfvbk dfj vbjdfk vb"),
  NotificationStaticModel(
      time: "2 days ago",
      isActive: false,
      name: "Demo1",
      img: kTinder5,
      dis: "bgfbfgbfd dfgfhfghdf dgdfv"),
  NotificationStaticModel(
      time: "1 day ago",
      isActive: true,
      name: "Demo2",
      img: kTinder6,
      dis: "dsvjkdjfvndfvbk dfj vbjdfk vb"),
  NotificationStaticModel(
      time: "2 days ago",
      isActive: false,
      name: "Demo1",
      img: kTinder5,
      dis: "bgfbfgbfd dfgfhfghdf dgdfv"),
  NotificationStaticModel(
      time: "2 min ago",
      isActive: true,
      name: "Abc",
      img: kTinder1,
      dis: "jdfhjdkfbndkb db kdsb d"),
  NotificationStaticModel(
      time: "12 min ago",
      isActive: true,
      name: "Xyz",
      img: kTinder2,
      dis: "dsvjkdjfvndfvbk dfj vbjdfk vb"),
  NotificationStaticModel(
      time: "23 min ago",
      isActive: false,
      name: "Text",
      img: kTinder3,
      dis: "sdvdfvdvdsvsdvsdvsd sdsdf"),
  NotificationStaticModel(
      time: "Yesterday",
      isActive: false,
      name: "Demo",
      img: kTinder4,
      dis: "dsvjkdjfvndfvbk dfj vbjdfk vb"),
  NotificationStaticModel(
      time: "2 days ago",
      isActive: false,
      name: "Demo1",
      img: kTinder5,
      dis: "bgfbfgbfd dfgfhfghdf dgdfv"),
  NotificationStaticModel(
      time: "1 day ago",
      isActive: true,
      name: "Demo2",
      img: kTinder6,
      dis: "dsvjkdjfvndfvbk dfj vbjdfk vb"),
  NotificationStaticModel(
      time: "1 day ago",
      isActive: true,
      name: "Demo2",
      img: kTinder6,
      dis: "dsvjkdjfvndfvbk dfj vbjdfk vb"),
];
