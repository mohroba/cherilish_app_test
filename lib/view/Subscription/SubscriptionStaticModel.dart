import '../../utils/app_images.dart';

class SubscriptionModel {
  String? plan;
  String? price;
  String? month;
  String? dis1;
  String? dis2;
  String? dis3;
  String? icon;
  bool? isSelected;

  SubscriptionModel(
      {this.plan,
      this.price,
      this.month,
      this.dis1,
      this.dis2,
      this.dis3,
      this.icon,
      this.isSelected});

  SubscriptionModel.fromJson(Map<String, dynamic> json) {
    plan = json["plan"];
    price = json["price"];
    month = json["month"];
    dis1 = json["dis1"];
    dis2 = json["dis2"];
    dis3 = json["dis3"];
    icon = json["icon"];
    isSelected = json["isSelected"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["plan"] = plan;
    data["price"] = price;
    data["month"] = month;
    data["dis1"] = dis1;
    data["dis2"] = dis2;
    data["dis3"] = dis3;
    data["icon"] = icon;
    data["isSelected"] = isSelected;
    return data;
  }
}

List<SubscriptionModel> subscription = [
  SubscriptionModel(
    isSelected: false,
    price: "SEK 00",
    icon: kCheck,
    plan: "7 Days Free Plan",
    month: "month",
    dis1: "Enjoy a complimentary 7-day trial of our premium features.",
    dis2:
        "During the trial period, you can experience the full range of benefits our platform offers.",
    dis3: "",
  ),
  SubscriptionModel(
    isSelected: false,
    price: "SEK 28",
    icon: kCheck,
    plan: "Premium Plan",
    month: "month",
    dis1: "Free plan is included",
    dis2: "The option to initiate communication with other users.",
    dis3: "Chat functionality available in multiple languages.",
  ),
  SubscriptionModel(
    isSelected: false,
    price: "SEK 00",
    icon: kCheck,
    plan: "Plus Plan",
    month: "month",
    dis1: "In addition to premium features, Plus subscribers receive",
    dis2: "Enhanced visibility and priority listing in user searches.",
    dis3: "Exclusive access to advanced filters for refined searches.",
  ),
  SubscriptionModel(
    isSelected: false,
    price: "SEK 30",
    icon: kCheck,
    plan: "Gold Plan",
    month: "month",
    dis1:
        "Gold subscribers enjoy all the benefits of Premium and Plus, along with",
    dis2: "Enhanced privacy controls.",
    dis3: "Advanced matchmaking algorithms for more tailored connections.",
  ),
  SubscriptionModel(
    isSelected: false,
    price: "SEK 00",
    icon: kCheck,
    plan: "Platinum Plan",
    month: "month",
    dis1:
        "Gold subscribers enjoy all the benefits of Premium and Plus, along with",
    dis2: "Enhanced privacy controls.",
    dis3: "Advanced matchmaking algorithms for more tailored connections.",
  ),
];

class PaymentModel {
  String? card;
  String? icon;
  bool? isSelected;

  PaymentModel({this.card, this.icon, this.isSelected});

  PaymentModel.fromJson(Map<String, dynamic> json) {
    card = json["card"];
    icon = json["icon"];
    isSelected = json["isSelected"];
  }
}

List<PaymentModel> paymentModel = [
  PaymentModel(
      icon: kMastercard,
      isSelected: false,
      card: "Axis Bank **** **** **** 8395"),
  PaymentModel(
      icon: kVisa, isSelected: false, card: "Axis Bank **** **** **** 8395"),
];

class UpiModel {
  String? card;
  String? icon;
  bool? isSelected;

  UpiModel({this.card, this.icon, this.isSelected});

  UpiModel.fromJson(Map<String, dynamic> json) {
    card = json["card"];
    icon = json["icon"];
    isSelected = json["isSelected"];
  }
}

List<UpiModel> upiModel = [
  UpiModel(icon: kGooglePay, isSelected: false, card: "Google Pay"),
  UpiModel(icon: kApplePay, isSelected: false, card: "Apple Pay"),
  UpiModel(icon: kSamsung, isSelected: false, card: "Samsung Pay"),
];
