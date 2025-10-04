import 'package:flutter/material.dart';

class LanguageStaticModel {
  String? image;
  String? name;
  String? languageCode;
  String? languageName;
  Color? color;

  LanguageStaticModel(
      {this.image,
      this.name,
      this.languageCode,
      this.languageName,
      this.color});
}

List<LanguageStaticModel> languageListModel = [
  LanguageStaticModel(
      image:
          "https://cdn.britannica.com/82/5782-004-BD7056FF/Flag-United-Arab-Emirates.jpg",
      name: "Arabic",
      languageCode: "ar",
      languageName: "عربي",
      color: Colors.green),
  LanguageStaticModel(
      image: "https://cdn.britannica.com/97/897-004-232BDF01/Flag-Germany.jpg",
      name: "German",
      languageCode: "de",
      languageName: "Deutsch",
      color: Colors.red),
  LanguageStaticModel(
      image: "https://www.worldatlas.com/r/w1200/img/flag/uk-flag.jpg",
      name: "English",
      languageCode: "en",
      languageName: "English",
      color: Colors.teal),
  LanguageStaticModel(
      image:
          "https://img.freepik.com/premium-vector/spanish-flag-spain-country-national-identity_8071-1617.jpg",
      name: "Spanish",
      languageCode: "es",
      languageName: "Española",
      color: Colors.pinkAccent),
  LanguageStaticModel(
      image:
          "https://img.freepik.com/premium-vector/flag-france-national-country-symbol-illustration-vector-illustration-available-download_508524-147.jpg",
      name: "French",
      languageCode: "fr",
      languageName: "Français",
      color: Colors.purple),
  LanguageStaticModel(
      image:
          "https://upload.wikimedia.org/wikipedia/en/thumb/4/41/Flag_of_India.svg/1200px-Flag_of_India.svg.png",
      name: "Hindi",
      languageCode: "hi",
      languageName: "हिंदी",
      color: Colors.orange),
  LanguageStaticModel(
      image:
          "https://static.vecteezy.com/system/resources/previews/026/706/083/non_2x/italy-flag-symbol-isolated-on-white-background-greeting-card-national-independence-day-of-the-italian-republic-illustration-vector.jpg",
      name: "Italian",
      languageCode: "it",
      languageName: "Italiana",
      color: Colors.greenAccent),
  LanguageStaticModel(
      image:
          "https://static.vecteezy.com/system/resources/previews/011/220/260/non_2x/flag-of-russia-the-national-banner-of-the-russian-federation-country-symbols-illustration-vector.jpg",
      name: "Russian",
      languageCode: "ru",
      languageName: "Русский",
      color: Colors.blueAccent),
  LanguageStaticModel(
      image:
          "https://img.freepik.com/premium-vector/turkey-flag-background-vector-illustration-national-flag-turkish-national-flag-symbol-patriotism-country-flag-icon_754208-44.jpg",
      name: "Turkish",
      languageCode: "tr",
      languageName: "Türkçe",
      color: Colors.cyan),
  LanguageStaticModel(
    image:
        "https://www.norden.org/sites/default/files/styles/content_size_800/public/images/Svensk%2520flag693684.jpeg?itok=o7gwHOSh",
    name: "Swedish",
    languageCode: "sv",
    languageName: "svenska",
    color: const Color(0xff006AA7),
  ),
  LanguageStaticModel(
    image: "https://cdn.britannica.com/52/3552-004-83ABA964/Flag-Poland.jpg",
    name: "Polska",
    languageCode: "pl",
    languageName: "Polish",
    color: const Color(0xffEC193E),
  ),
  LanguageStaticModel(
    image:
        "https://cdn.britannica.com/82/2982-004-84A2A71E/flag-prototype-Netherlands-countries-European-flags.jpg",
    name: "Nederlands",
    languageCode: "nl",
    languageName: "Dutch",
    color: const Color(0xff004988),
  ),
  LanguageStaticModel(
    image: "https://cdn.britannica.com/14/4814-004-7C0DF1BB/Flag-Ukraine.jpg",
    name: "Україна",
    languageCode: "uk",
    languageName: "Ukraine",
    color: const Color(0xff007EBE),
  ),
  LanguageStaticModel(
    image: "https://cdn.britannica.com/07/8007-004-8CF0B1A9/Flag-Denmark.jpg",
    name: "dansk",
    languageCode: "da",
    languageName: "Danish",
    color: const Color(0xffB40F28),
  ),
  LanguageStaticModel(
    image: "https://cdn.britannica.com/01/3101-004-506325BB/Flag-Norway.jpg",
    name: "norsk",
    languageCode: "nb",
    languageName: "Norwegian",
    color: const Color(0xff153161),
  ),
  LanguageStaticModel(
    image: "https://cdn.britannica.com/90/7490-004-BAD4AA72/Flag-China.jpg",
    name: "中国人",
    languageCode: "zh",
    languageName: "Chinese",
    color: const Color(0xffF02A1D),
  ),
  LanguageStaticModel(
    image: "https://cdn.britannica.com/91/1791-004-DA3579A5/Flag-Japan.jpg",
    name: "日本語",
    languageCode: "ja",
    languageName: "Japanese",
    color: const Color(0xffCE0729),
  ),LanguageStaticModel(
    image: "https://cdn.britannica.com/22/1722-004-EAD033D8/Flag-Iran.jpg",
    name: "Farsi",
    languageCode: "fa",
    languageName: "Persian",
    color: const Color(0xff009D49),
  ),
];
