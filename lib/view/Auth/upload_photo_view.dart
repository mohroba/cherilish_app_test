import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/Response%20Model/FileUploadModel.dart';
import 'package:cherlish/Response%20Model/UserFilesModel.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/widget/bottom_nav.dart';
import 'package:cherlish/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../main.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/loader.dart';
import '../../widget/progress_bar.dart';
import '../language/language_view.dart';
import 'FileUploadProvider/fileUploadProvider.dart';

class UploadPhotoView extends StatefulWidget {
  String whereComeTo;
  List<String>? images;

  UploadPhotoView({super.key, required this.whereComeTo, this.images});

  @override
  State<UploadPhotoView> createState() => _UploadPhotoViewState();
}

class _UploadPhotoViewState extends State<UploadPhotoView> {
  List<String> userImagesList = [];
  FileUploadModel? fileUploadModel;
  UserFilesModel? userFilesModel;
  List<String> imageList = [];

  bool areImagesUploaded() {
    return imageList.isEmpty; // Check if images are uploaded
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FileUploadProviderModel>(builder: (
      context,
      fileUploadProviderData,
      child,
    ) {
      print("userImagesList is ${userImagesList.length}");
      try {
        print("url us ${ApiConfig.imageUrl}${userImagesList[0]}");
      } catch (E) {}
      return SizedBox(
        child: Scaffold(
          appBar: AppBar(
            leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Image.asset(
                kBackLogo,
                scale: 5,
              ),
            ),
            centerTitle: true,
            toolbarHeight: 85,
            backgroundColor: kBackground,
            elevation: 0,
            title: Image.asset(
              kAppRedLogo,
              scale: 6,
            ),
          ),
          backgroundColor: kBackground,
          body: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Spacer(),
                      Spacer(),
                    ],
                  ),
                  widget.whereComeTo == "Personal info"
                      ? const SizedBox()
                      : RichText(
                          text: TextSpan(
                              text: "7",
                              style: kRegularTextStyle.copyWith(
                                  color: kRedDE, fontSize: 20),
                              children: [
                                TextSpan(
                                  text: "/7",
                                  style: kRegularTextStyle.copyWith(
                                      color: kBlack12, fontSize: 20),
                                )
                              ]),
                        ),
                  kHeightGap(16.0),
                  widget.whereComeTo == "Personal info"
                      ? const SizedBox()
                      : progressBar(0.0),
                  kHeightGap(20.0),
                  Text(
                      AppLocalizations.of(context)?.upload_your_photos ??
                          "Upload Your Photos",
                      style: kRegularTextStyle.copyWith(
                          fontSize: 24, color: kRedDE)),
                  kHeightGap(20.0),
                  //
                  if (widget.whereComeTo == "Personal info") ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          alignment: Alignment.topRight,
                          children: [
                            Container(
                              height: 226,
                              width: 240,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                image: userImagesList.isNotEmpty
                                    ? userImagesList[0].isNotEmpty
                                        ? DecorationImage(
                                            fit: BoxFit.cover,
                                            image: NetworkImage(userImagesList[
                                                        0]
                                                    .contains('https')
                                                ? userImagesList[0]
                                                : "${ApiConfig.imageUrl}${userImagesList[0]}"),
                                          )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(kDummy1),
                                          )
                                    : const DecorationImage(
                                        fit: BoxFit.cover,
                                        image: AssetImage(kDummy1),
                                      ),
                              ),
                            ),
                            userImagesList.isNotEmpty
                                ? userImagesList[0].isNotEmpty
                                    ? const SizedBox.shrink()
                                    : Positioned(
                                        bottom: 10,
                                        right: 40,
                                        left: 40,
                                        child: InkWell(
                                          onTap: () {
                                            userProfileImageUpload(
                                                fileUploadProviderData, 0);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(10.0),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                                color: kPureWhite
                                                    .withOpacity(0.65)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  kCameraLogo,
                                                  scale: 4,
                                                ),
                                                kWidthGap(10.0),
                                                Text(
                                                  AppLocalizations.of(context)
                                                          ?.change_photo ??
                                                      "Change Photo",
                                                  style: kRegularTextStyle
                                                      .copyWith(
                                                          color: kRedDE,
                                                          fontSize: 12.0),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      )
                                : Positioned(
                                    bottom: 10,
                                    right: 40,
                                    left: 40,
                                    child: InkWell(
                                      onTap: () {
                                        userProfileImageUpload(
                                            fileUploadProviderData, 0);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(10.0),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            color:
                                                kPureWhite.withOpacity(0.65)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              kCameraLogo,
                                              scale: 4,
                                            ),
                                            kWidthGap(10.0),
                                            Text(
                                              AppLocalizations.of(context)
                                                      ?.change_photo ??
                                                  "Change Photo",
                                              style: kRegularTextStyle.copyWith(
                                                  color: kRedDE,
                                                  fontSize: 12.0),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                            // userImagesList[0].isEmpty
                            //     ? SizedBox()
                            //     : closeicon(ontap: () {
                            //         setState(() {
                            //           userImagesList[0] = "";
                            //         });
                            //       })
                          ],
                        ),
                        kWidthGap(10.0),
                        Expanded(
                          child: Column(
                            children: [
                              Stack(
                                alignment: Alignment.topRight,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      userProfileImageUpload(
                                          fileUploadProviderData, 1);
                                    },
                                    child: Container(
                                      height: 108,
                                      width: 110,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        image: userImagesList.length == 2
                                            ? userImagesList[1].isNotEmpty
                                                ? DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: NetworkImage(
                                                        userImagesList[1]
                                                                .contains(
                                                                    'https')
                                                            ? userImagesList[1]
                                                            : "${ApiConfig.imageUrl}${userImagesList[1]}"),
                                                  )
                                                : const DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: AssetImage(kDummy),
                                                  )
                                            : const DecorationImage(
                                                fit: BoxFit.cover,
                                                image: AssetImage(kDummy),
                                              ),
                                      ),
                                    ),
                                  ),
                                  // userImagesList[1].isEmpty
                                  //     ? SizedBox()
                                  //     : closeicon(ontap: () {
                                  //         setState(() {
                                  //           userImagesList[1] = "";
                                  //         });
                                  //       })
                                ],
                              ),
                              kHeightGap(10.0),
                              Stack(
                                alignment: Alignment.topRight,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      userProfileImageUpload(
                                          fileUploadProviderData, 2);
                                    },
                                    child: Container(
                                      height: 108,
                                      width: 110,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        image: userImagesList.length == 3
                                            ? userImagesList[2].isNotEmpty
                                                ? DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: NetworkImage(
                                                        userImagesList[2]
                                                                .contains(
                                                                    'https')
                                                            ? userImagesList[2]
                                                            : "${ApiConfig.imageUrl}${userImagesList[2]}"),
                                                  )
                                                : const DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: AssetImage(kDummy),
                                                  )
                                            : const DecorationImage(
                                                fit: BoxFit.cover,
                                                image: AssetImage(kDummy),
                                              ),
                                      ),
                                    ),
                                  ),
                                  // userImagesList[2].isEmpty
                                  //     ? SizedBox()
                                  //     : closeicon(ontap: () {
                                  //         setState(() {
                                  //           userImagesList[2] = "";
                                  //         });
                                  //       })
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    kHeightGap(10.0),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              userProfileImageUpload(fileUploadProviderData, 3);
                            },
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                Container(
                                  height: 108,
                                  width: 108,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    image: userImagesList.length == 4
                                        ? userImagesList[3].isNotEmpty
                                            ? DecorationImage(
                                                fit: BoxFit.cover,
                                                image: NetworkImage(userImagesList[
                                                            3]
                                                        .contains('https')
                                                    ? userImagesList[3]
                                                    : "${ApiConfig.imageUrl}${userImagesList[3]}"))
                                            : const DecorationImage(
                                                fit: BoxFit.cover,
                                                image: AssetImage(
                                                    kDummy), // Replace with your dummy image path
                                              )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(
                                                kDummy), // Replace with your dummy image path
                                          ),
                                  ),
                                ),
                                // userImagesList[3].isEmpty
                                //     ? SizedBox()
                                //     : closeicon(ontap: () {
                                //         setState(() {
                                //           userImagesList[3] = "";
                                //         });
                                //       })
                              ],
                            ),
                          ),
                        ),
                        kWidthGap(10.0),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              userProfileImageUpload(fileUploadProviderData, 4);
                            },
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                Container(
                                  height: 108,
                                  width: 108,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    image: userImagesList.length == 5
                                        ? userImagesList[4].isNotEmpty
                                            ? DecorationImage(
                                                fit: BoxFit.cover,
                                                image: NetworkImage(userImagesList[
                                                            4]
                                                        .contains('https')
                                                    ? userImagesList[4]
                                                    : "${ApiConfig.imageUrl}${userImagesList[4]}"),
                                              )
                                            : const DecorationImage(
                                                fit: BoxFit.cover,
                                                image: AssetImage(
                                                    kDummy), // Replace with your dummy image path
                                              )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(
                                                kDummy), // Replace with your dummy image path
                                          ),
                                  ),
                                ),
                                // userImagesList[4].isEmpty
                                //     ? SizedBox()
                                //     : closeicon(ontap: () {
                                //         setState(() {
                                //           userImagesList[4] = "";
                                //         });
                                //       })
                              ],
                            ),
                          ),
                        ),
                        kWidthGap(20.0),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              userProfileImageUpload(fileUploadProviderData, 5);
                            },
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                Container(
                                  height: 108,
                                  width: 115,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    image: userImagesList.length == 6
                                        ? userImagesList[5].isNotEmpty
                                            ? DecorationImage(
                                                fit: BoxFit.cover,
                                                image: NetworkImage(userImagesList[
                                                            5]
                                                        .contains('https')
                                                    ? userImagesList[5]
                                                    : "${ApiConfig.imageUrl}${userImagesList[5]}"),
                                              )
                                            : const DecorationImage(
                                                fit: BoxFit.cover,
                                                image: AssetImage(kDummy),
                                              )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(kDummy),
                                          ),
                                  ),
                                ),
                                // userImagesList[5].isEmpty
                                //     ? SizedBox()
                                //     : closeicon(ontap: () {
                                //         setState(() {
                                //           userImagesList[5] = "";
                                //         });
                                //       })
                              ],
                            ),
                          ),
                        ),
                        kWidthGap(5.0),
                      ],
                    ),
                    kHeightGap(40.0),
                  ] else ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: 226,
                              width: 240,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                image: fileUploadProviderData
                                        .uploadedImages.isNotEmpty
                                    ? fileUploadProviderData
                                                .uploadedImages[0] !=
                                            null
                                        ? DecorationImage(
                                            fit: BoxFit.cover,
                                            image: FileImage(File(
                                                fileUploadProviderData
                                                        .uploadedImages[0]
                                                        ?.path ??
                                                    "")),
                                          )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(kDummy1),
                                          )
                                    : const DecorationImage(
                                        fit: BoxFit.cover,
                                        image: AssetImage(kDummy1),
                                      ),
                              ),
                            ),
                            Positioned(
                              bottom: 10,
                              right: 40,
                              left: 40,
                              child: InkWell(
                                onTap: () {
                                  userProfileImageUpload(
                                      fileUploadProviderData, 0);
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(10.0),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.0),
                                      color: kPureWhite.withOpacity(0.65)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        kCameraLogo,
                                        scale: 4,
                                      ),
                                      kWidthGap(10.0),
                                      Text(
                                        AppLocalizations.of(context)
                                                ?.change_photo ??
                                            "Change Photo",
                                        style: kRegularTextStyle.copyWith(
                                            color: kRedDE, fontSize: 12.0),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        kWidthGap(10.0),
                        Expanded(
                          child: Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  userProfileImageUpload(
                                      fileUploadProviderData, 1);
                                },
                                child: Container(
                                  height: 108,
                                  width: 110,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    image: fileUploadProviderData
                                                .uploadedImages[1] !=
                                            null
                                        ? DecorationImage(
                                            fit: BoxFit.cover,
                                            image: FileImage(
                                              File(fileUploadProviderData
                                                      .uploadedImages[1]
                                                      ?.path ??
                                                  ""),
                                            ),
                                          )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(kDummy),
                                          ),
                                  ),
                                ),
                              ),
                              kHeightGap(10.0),
                              GestureDetector(
                                onTap: () {
                                  userProfileImageUpload(
                                      fileUploadProviderData, 2);
                                },
                                child: Container(
                                  height: 108,
                                  width: 110,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    image: fileUploadProviderData
                                                .uploadedImages[2] !=
                                            null
                                        ? DecorationImage(
                                            fit: BoxFit.cover,
                                            image: FileImage(
                                              File(fileUploadProviderData
                                                      .uploadedImages[2]
                                                      ?.path ??
                                                  ""),
                                            ),
                                          )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(kDummy),
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    kHeightGap(10.0),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              userProfileImageUpload(fileUploadProviderData, 3);
                            },
                            child: Container(
                              height: 108,
                              width: 108,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                image:
                                    fileUploadProviderData.uploadedImages[3] !=
                                            null
                                        ? DecorationImage(
                                            fit: BoxFit.cover,
                                            image: FileImage(
                                              File(fileUploadProviderData
                                                      .uploadedImages[3]
                                                      ?.path ??
                                                  ""),
                                            ),
                                          )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(
                                                kDummy), // Replace with your dummy image path
                                          ),
                              ),
                            ),
                          ),
                        ),
                        kWidthGap(10.0),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              userProfileImageUpload(fileUploadProviderData, 4);
                            },
                            child: Container(
                              height: 108,
                              width: 108,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                image:
                                    fileUploadProviderData.uploadedImages[4] !=
                                            null
                                        ? DecorationImage(
                                            fit: BoxFit.cover,
                                            image: FileImage(File(
                                                fileUploadProviderData
                                                        .uploadedImages[4]
                                                        ?.path ??
                                                    "")),
                                          )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(
                                                kDummy), // Replace with your dummy image path
                                          ),
                              ),
                            ),
                          ),
                        ),
                        kWidthGap(10.0),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              userProfileImageUpload(fileUploadProviderData, 5);
                            },
                            child: Container(
                              height: 108,
                              width: 108,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                image:
                                    fileUploadProviderData.uploadedImages[5] !=
                                            null
                                        ? DecorationImage(
                                            fit: BoxFit.cover,
                                            image: FileImage(File(
                                                fileUploadProviderData
                                                        .uploadedImages[5]
                                                        ?.path ??
                                                    "")),
                                          )
                                        : const DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage(kDummy),
                                          ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    kHeightGap(40.0),
                  ],
                ],
              ),
            ),
          ),
          bottomSheet: Container(
            color: kBackground,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Button(
                onTap: () {
                  if (widget.whereComeTo == "Personal info") {
//                     for(int i =0; i< widget.images!.length; i++){
//                       log('widget.images:- ${widget.images![i]}');
//                       // for(int j =0; i< 6; j++){
//                       //   if(widget.images![i] != userImagesList[j] && userImagesList[j].isNotEmpty){
//                       //     imageList.add(userImagesList[j]);
//                       //   }else{
//                       //
//                       //   }
//                       // }
//                     }
//                     for(int i =0; i< userImagesList.length; i++){
//                       log('userImagesList ${userImagesList[i]}');
//                     }
//
//                     for(int i =0; i< userImagesList.length; i++){
//                       for(int j =0; i< widget.images!.length; j++){
//                         if(userImagesList[i].isNotEmpty && userImagesList[i] != widget.images![j]){
// log('Unmatched:- ${userImagesList[i]}');
//                         }
//                       }
//                     }
                    log('ImgaeList length:- ${imageList.length}');
                    userFiles();
                  } else {
                    areImagesUploaded()
                        ? Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LanguageView(),
                            ),
                          )
                        : userFiles();
                  }
                },
                buttonText: AppLocalizations.of(context)?.save ?? "Save"),
          ),
        ),
      );
    });
  }

  Widget closeicon({required void Function() ontap}) {
    return InkWell(
      onTap: ontap,
      child: Container(
        padding: const EdgeInsets.all(4),
        margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
        decoration: const BoxDecoration(
            color: kPureWhite,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: kGrayD9, blurRadius: 5, spreadRadius: 2.0),
            ]),
        child: const Icon(
          Icons.close,
          color: kOrange,
        ),
      ),
    );
  }

  void fetchUploadedImages() {
    if (widget.whereComeTo == "Personal info" && widget.images!.isNotEmpty) {
      log('userImagesList before ${userImagesList.length}');
      print("length 1${userImagesList.length}");
      userImagesList = List.generate(6, (index) => "");
      print("length 3${userImagesList.length}");
      for (var element in userImagesList) {
        log("userImagesList before $element");
      }
      print("length 2${userImagesList.length}");
      for (int i = 0; i < widget.images!.length; i++) {
        userImagesList.removeAt(i);
        userImagesList.insert(i, widget.images![i]);
      }
      print("length 4 ${userImagesList.length}");
      for (var element in userImagesList) {
        log("userImagesList after $element");
      }
      print("length 5${userImagesList.length}");
      log('userImagesList after ${userImagesList.length}');
    } else {
      userImagesList = List.generate(6, (index) => "");
    }
  }

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      Future.microtask(() {
        context.read<FileUploadProviderModel>().init();
      });
      context.read<Progress>().setProgresss = 7 / 7;
    });
    fetchUploadedImages();
  }

  Future<void> userFiles() async {
    Map<String, dynamic> jsonData = {
      "files": imageList,
    };
    showLoader(context);
    await apiProvider.callUserFilesApi(jsonData).then((response) {
      Navigator.pop(context);
      if (response.success == true) {
        userFilesModel = response;
        widget.whereComeTo == "Personal info"
            ? Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const BottomBarScreen()),
                (route) => false)
            : Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LanguageView(),
                ),
              );
        imageList.clear();
        log("Image Clear ---------------- >$imageList");
      } else {}
    });
  }

  Future<void> userProfileImageUpload(
      FileUploadProviderModel fileUploadProviderData, int index) async {
    XFile? value = await fileUploadProviderData.pickImage(ImageSource.gallery);
    CroppedFile? croppedFile =
        await ImageCropper().cropImage(sourcePath: value?.path ?? "");

    log('value');
    log("${croppedFile?.path}");
    if (croppedFile != null) {
      EasyLoading.show();
      final request = http.MultipartRequest(
        "POST",
        Uri.parse(ApiConfig.fileUpload),
      );
      request.files.add(
        await http.MultipartFile.fromPath('image', File(croppedFile.path).path),
      );
      try {
        var response = await request.send().whenComplete(() {
          EasyLoading.dismiss();
        });

        if (response.statusCode == 200) {
          final jsonResponse = await response.stream.bytesToString();
          var decodedData = jsonDecode(jsonResponse);
          log('Upload Profile image >>>>>> $decodedData');
          if (decodedData['status'] == 200) {
            var imagePath = decodedData['data']["upload"];
            Fluttertoast.showToast(msg: decodedData['message'] ?? "");
            print("index $index");
            if (widget.whereComeTo == "Personal info") {
              print("length > ${userImagesList.length}");
              setState(() {
                if (userImagesList.isNotEmpty) {
                  userImagesList.removeAt(index);
                  userImagesList.insert(index, "$imagePath");
                } else {
                  userImagesList.insert(index, "$imagePath");
                }

                print("print is :: ${userImagesList.length}");
                imageList.add("$imagePath");
              });
              for (var element in userImagesList) {
                log('userImages:- $element');
              }
            } else {
              print("print is :: ${userImagesList.length}");
              setState(() {
                fileUploadProviderData.uploadedImages[index] =
                    File(croppedFile.path.toString());

                if (imageList.length > index) {
                  imageList[index] = imagePath;
                } else {
                  imageList.add(imagePath);
                }
                log("Images-------------->$imageList");
              });
            }
          } else {
            Fluttertoast.showToast(msg: decodedData['message'] ?? "");
          }
        } else {
          EasyLoading.dismiss();
          Fluttertoast.showToast(
            msg: 'Failed to upload image. Status code: ${response.statusCode}',
          );
        }
      } catch (e) {
        EasyLoading.dismiss();
        log('Error: $e');
      } finally {
        EasyLoading.dismiss();
        // Navigator.pop(context);
      }
    }
  }
}
