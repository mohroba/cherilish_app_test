import 'dart:developer';
import 'dart:io';

import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/utils/size_gap.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/view/Auth/AuthProvider/AuthProvider.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../Loaction/auto_complete.dart';
import '../../Netowork Service/local_service/local_config.dart';
import '../../function/image_pick.dart';
import '../../main.dart';
import '../../utils/app_colors.dart';
import '../../widget/custom_drop.dart';
import '../../widget/image_pick_popup.dart';
import '../../widget/outline_input_filed.dart';
import 'Profile_Edit_Provider/profile_edit_provider.dart';

class PersonalInfoEditScreen extends StatefulWidget {
  const PersonalInfoEditScreen({super.key});

  @override
  State<PersonalInfoEditScreen> createState() => _PersonalInfoEditScreenState();
}

class _PersonalInfoEditScreenState extends State<PersonalInfoEditScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileEditProvider>(
        builder: (context, profileData, child) {
      print("image url ${profileData.getOwnProfileModel!.data!.profilePic}");
      log("profileData.religionController,--------------->${profileData.religionController.text.trim()}");
      return SizedBox(
          child: Scaffold(
        backgroundColor: kBackground,
        appBar: AppBar(
          backgroundColor: kRedDE,
          title: Text(AppLocalizations.of(context)?.personal_information ??
              "Personal Information"),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12),
          child: RefreshIndicator(
            color: kRedE9,
            backgroundColor: kBackground,
            onRefresh: () async {
              await profileData.userOwnProfileApi().then((value) {
                profileData.callAllCategory();
              });
            },
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        height: 98,
                        width: 98,
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: kGrayA7)),
                        child: profileData.profileImageUpdate.isEmpty
                            ? Image.network(
                                height: 98,
                                width: 98,
                                alignment: Alignment.center,
                                "${ApiConfig.imageUrl}${profileData.getOwnProfileModel!.data!.profilePic}",
                                fit: BoxFit.cover,
                              )
                            : Image.network(
                                height: 98,
                                width: 98,
                                alignment: Alignment.center,
                                "${ApiConfig.imageUrl}${profileData.profileImageUpdate}",
                                fit: BoxFit.cover,
                              ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(3.0),
                        decoration: const BoxDecoration(
                            color: kRedDE, shape: BoxShape.circle),
                        child: InkWell(
                            onTap: () {
                              showImagePickerDialogue(context, onCameraTap: () {
                                CroppedFile? chosenFiles;
                                profileData
                                    .pickImage(ImageSource.camera)
                                    .then((value1) async {
                                  if (value1 != null) {
                                    Navigator.pop(context);
                                    chosenFiles =
                                        await cropImage(File(value1.path));

                                    log("Image Upload ${value1.path}");
                                    // return;
                                    if (chosenFiles != null) {
                                      profileData.profilePicUpload(
                                          imageFile:
                                              File(chosenFiles?.path ?? ""));
                                    }
                                  }
                                });
                              }, onGalleryTap: () {
                                CroppedFile? chosenFilesGallery;
                                profileData
                                    .pickImage(ImageSource.gallery)
                                    .then((value1) async {
                                  if (value1 != null) {
                                    Navigator.pop(context);
                                    chosenFilesGallery =
                                        await cropImage(File(value1.path));
                                    log("Image Upload ${value1.path}");
                                    if (chosenFilesGallery != null) {
                                      profileData.profilePicUpload(
                                          imageFile: File(
                                              chosenFilesGallery?.path ?? ""));
                                    }
                                  }
                                });
                              });
                            },
                            child: const Icon(Icons.edit,
                                size: 20, color: kPureWhite)),
                      ),
                    ],
                  ),
                  heightGap(30.0),
                  Row(
                    children: [
                      const Icon(Icons.circle, color: kRedDE, size: 12),
                      kWidthGap(8.0),
                      Text(
                        AppLocalizations.of(context)?.basic_details ??
                            "Basic Details",
                        style: kBoldTextStyle.copyWith(
                            fontSize: 16.0, color: kRedDE),
                      ),
                    ],
                  ),
                  heightGap(10.0),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)?.first_Name ??
                                  "First Name",
                              style: kRegularTextStyle.copyWith(fontSize: 13.0),
                            ),
                            heightGap(4.0),
                            OutlineInputField(
                              hintText: AppLocalizations.of(context)
                                      ?.enter_first_fame ??
                                  "Enter first name",
                              controller: profileData.firstNameController,
                            ),
                          ],
                        ),
                      ),
                      widthGap(16.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)?.last_fame ??
                                  "Last Name",
                              style: kRegularTextStyle.copyWith(fontSize: 13.0),
                            ),
                            heightGap(4.0),
                            OutlineInputField(
                              hintText: AppLocalizations.of(context)
                                      ?.enter_last_fame ??
                                  "Enter last name",
                              controller: profileData.lastNameController,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  heightGap(16.0),
                  Text(
                    AppLocalizations.of(context)?.email ?? "Email",
                    style: kRegularTextStyle.copyWith(fontSize: 13.0),
                  ),
                  heightGap(4.0),
                  OutlineInputField(
                    suffix: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.3),
                        ),
                      ),
                      child: InkWell(
                        onTap: () {
                          context.read<AuthProvider>().checkMobileNumber(
                                type: "email",
                                email: profileData.emailController.text,
                              );
                        },
                        child: const Center(
                            child: Icon(
                          Icons.check,
                          size: 25,
                          color: Colors.green,
                        )),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return AppLocalizations.of(context)
                                ?.please_enter_an_email ??
                            'Please enter an email';
                      } else if (!RegExp(
                              r'\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}\b',
                              caseSensitive: false)
                          .hasMatch(value)) {
                        return AppLocalizations.of(context)
                                ?.please_enter_a_valid_email ??
                            'Please enter a valid email';
                      }
                      return null; // Return null if the input is valid
                    },
                    hintText: AppLocalizations.of(context)?.enter_email ??
                        "Enter email",
                    controller: profileData.emailController,
                  ),
                  heightGap(16.0),
                  Text(
                      AppLocalizations.of(context)?.mobile_number ??
                          'Mobile Number',
                      style: kRegularTextStyle.copyWith(
                          fontSize: 13, color: kBlack12)),
                  kHeightGap(4.0),
                  Container(
                    height: 48.0,
                    padding: const EdgeInsets.all(5.0),
                    decoration: BoxDecoration(
                      color: kPureWhite,
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: kGrayD9,
                        width: 1.0,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        kWidthGap(10.0),
                        Text(
                          "+${sp?.getString(LocalConfig.countryCode) ?? profileData.getOwnProfileModel?.data?.dialCode ?? ""}",
                          style: kRegularTextStyle.copyWith(
                              fontSize: 14, color: kGray68),
                        ),
                        InkWell(
                          onTap: () {
                            showCountryPicker(
                              context: context,
                              countryListTheme: const CountryListThemeData(
                                flagSize: 25,
                                backgroundColor: Colors.white,
                              ),
                              showPhoneCode: true,
                              onSelect: (Country country) {
                                log('Select country: ${country.displayName}');
                                profileData.countryCode = country.phoneCode;
                                log("County code ${profileData.countryCode}");
                                setState(() {});
                              },
                            );
                          },
                          child: const Icon(
                            Icons.keyboard_arrow_down_outlined,
                            color: kGray68,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(top: 5.0, bottom: 5.0),
                          child: VerticalDivider(
                            thickness: 1.0,
                            color: kGray68,
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            maxLength: 12,
                            controller: profileData.phoneController,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            cursorColor: kGray68,
                            keyboardType: TextInputType.phone,
                            style: kRegularTextStyle.copyWith(
                              fontSize: 16.0,
                              color: kBlack12,
                            ),
                            decoration: InputDecoration(
                              suffixIcon: Container(
                                height: 45,
                                width: 45,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: Colors.grey.withOpacity(0.3),
                                  ),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    context
                                        .read<AuthProvider>()
                                        .checkMobileNumber(
                                            phoneNumber: profileData
                                                .phoneController.text,
                                            dialCode: sp?.getString(
                                                    LocalConfig.countryCode) ??
                                                profileData.getOwnProfileModel
                                                    ?.data?.dialCode ??
                                                "");
                                  },
                                  child: const Center(
                                      child: Icon(
                                    Icons.check,
                                    size: 25,
                                    color: Colors.green,
                                  )),
                                ),
                              ),
                              counterText: '',
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 10.0),
                              hintText:
                                  AppLocalizations.of(context)?.mobile_number ??
                                      'Mobile Number',
                              hintStyle: kRegularTextStyle.copyWith(
                                fontSize: 16.0,
                                color: kBlack12,
                              ),
                              border: const OutlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  heightGap(16.0),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)?.dob ?? "DOB",
                              style: kRegularTextStyle.copyWith(fontSize: 13.0),
                            ),
                            heightGap(4.0),
                            OutlineInputField(
                              onTap: () {
                                log('object');
                                DateTime currentDate = DateTime.now();
                                FocusScope.of(context).unfocus();
                                showDatePicker(
                                    initialEntryMode:
                                        DatePickerEntryMode.calendarOnly,
                                    context: context,
                                    initialDate: DateTime(currentDate.year - 18,
                                        currentDate.month, currentDate.day),
                                    firstDate: DateTime(1950, 1),
                                    lastDate: DateTime(currentDate.year,
                                        currentDate.month, currentDate.day),
                                    builder: (context, picker) {
                                      return Theme(
                                        data: ThemeData.dark().copyWith(
                                            colorScheme: ColorScheme.dark(
                                              primary: kRedDE,
                                              onPrimary: kPureWhite,
                                              surface: Colors.grey.shade200,
                                              onSurface: Colors.black,
                                            ),
                                            textTheme: const TextTheme(
                                              titleSmall: TextStyle(
                                                  color: Colors.black),
                                              bodyLarge: TextStyle(
                                                  color: Colors.black),
                                            ), dialogTheme: DialogThemeData(backgroundColor: kWhite)),
                                        child: picker!,
                                      );
                                    }).then((date) {
                                  if (date != null) {
                                    setState(() {
                                      profileData.selectedDate =
                                          date.toIso8601String();
                                      var myFormat =
                                          DateFormat('yyyy-MM-dd').format(date);
                                      profileData.dateController.text =
                                          myFormat;
                                      print(
                                          "data----------->${date.toIso8601String()}");
                                    });
                                  }
                                });
                              },
                              readOnly: true,
                              hintText:
                                  AppLocalizations.of(context)?.select_dob ??
                                      "Select DOB",
                              controller: profileData.dateController,
                              suffix: const Icon(
                                Icons.calendar_month,
                                color: kGray68,
                              ),
                            ),
                          ],
                        ),
                      ),
                      widthGap(16.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)?.gender ?? "Gender",
                              style: kRegularTextStyle.copyWith(fontSize: 13.0),
                            ),
                            heightGap(4.0),
                            profileData.allGenderList.isNotEmpty
                                ? IgnorePointer(
                                    child: CustomDropDown(
                                        items: profileData.allGenderList,
                                        hintText: AppLocalizations.of(context)
                                                ?.select_gender ??
                                            "Select Gender",
                                        controller: profileData.selectGender,
                                        onChanged: (value) {
                                          int index = profileData.genderList
                                              .indexWhere((element) =>
                                                  element.name == value);

                                          if (index >= 0) {
                                            log(profileData
                                                    .genderList[index].id ??
                                                "");
                                            log(profileData
                                                    .genderList[index].name ??
                                                "");
                                            profileData.selectedGenderID =
                                                profileData
                                                        .genderList[index].id ??
                                                    "";
                                            log(profileData.selectedGenderID ??
                                                "");
                                          } else {
                                            log("Selected value does not match any item in genderList");
                                            // Handle the case where the selected value doesn't match any item.
                                          }
                                        }),
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                      ),
                    ],
                  ),
                  heightGap(16.0),
                  Row(
                    children: [
                      const Icon(Icons.circle, color: kRedDE, size: 12),
                      kWidthGap(8.0),
                      Text(
                        AppLocalizations.of(context)?.personal_details ??
                            "Personal Details",
                        style: kBoldTextStyle.copyWith(
                            fontSize: 16.0, color: kRedDE),
                      ),
                    ],
                  ),
                  heightGap(15.0),
                  Text(
                    AppLocalizations.of(context)?.height ?? "Height",
                    style: kRegularTextStyle.copyWith(fontSize: 13),
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 200,
                        child: OutlineInputField(
                          hintText: profileData.selectedUnit == HeightUnit.ft
                              ? AppLocalizations.of(context)
                                      ?.please_select_height_in_ft ??
                                  "Please Select height in ft"
                              : AppLocalizations.of(context)
                                      ?.please_select_height_in_cm ??
                                  "Please Select height in cm",
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp("[0-9.]"))
                          ],
                          keyboardType: TextInputType.number,
                          controller: profileData.heightController,
                          onTap: profileData.selectedUnit == HeightUnit.ft
                              ? () {
                                  FocusScope.of(context)
                                      .requestFocus(FocusNode());
                                  showCupertinoModalPopup(
                                      context: context,
                                      builder: (context) {
                                        return Material(
                                          child: Container(
                                            // height: 200,
                                            color: kBackground,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 15),
                                                  child: SizedBox(
                                                    height: 200,
                                                    child: Row(
                                                      children: [
                                                        Expanded(
                                                          flex: 3,
                                                          child:
                                                              CupertinoPicker(
                                                            itemExtent: 32.0,
                                                            onSelectedItemChanged:
                                                                (int index) {
                                                              log("${index + 1}");
                                                              setState(() {
                                                                profileData.ft =
                                                                    (index + 1);
                                                                profileData
                                                                        .heightController
                                                                        .text =
                                                                    "${profileData.ft}' ${profileData.inches}\"";
                                                              });
                                                            },
                                                            children:
                                                                List.generate(
                                                                    12,
                                                                    (index) {
                                                              return Center(
                                                                child: Text(
                                                                    '${index + 1}'),
                                                              );
                                                            }),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Center(
                                                            child: Text(
                                                              AppLocalizations.of(
                                                                          context)
                                                                      ?.ft ??
                                                                  'ft',
                                                              style:
                                                                  const TextStyle(
                                                                decoration:
                                                                    TextDecoration
                                                                        .none,
                                                                fontSize: 16,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child:
                                                              CupertinoPicker(
                                                            itemExtent: 32.0,
                                                            onSelectedItemChanged:
                                                                (int index) {
                                                              log(index
                                                                  .toString());
                                                              setState(() {
                                                                profileData
                                                                        .inches =
                                                                    (index);
                                                                profileData
                                                                        .heightController
                                                                        .text =
                                                                    "${profileData.ft}' ${profileData.inches}\"";
                                                              });
                                                            },
                                                            children:
                                                                List.generate(
                                                                    12,
                                                                    (index) {
                                                              return Center(
                                                                child: Text(
                                                                    '$index'),
                                                              );
                                                            }),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 3,
                                                          child: Center(
                                                            child: Text(
                                                              AppLocalizations.of(
                                                                          context)
                                                                      ?.inches ??
                                                                  'inches',
                                                              style:
                                                                  const TextStyle(
                                                                decoration:
                                                                    TextDecoration
                                                                        .none,
                                                                fontSize: 16,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 30,
                                                ),
                                                // const Spacer(),
                                                Padding(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 20,
                                                          vertical: 20)
                                                      .copyWith(top: 8),
                                                  child: Button(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    buttonText:
                                                        AppLocalizations.of(
                                                                    context)
                                                                ?.update ??
                                                            "Update",
                                                    // width: MediaQuery.of(context).size.width / 3,
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        );
                                      });
                                }
                              : null,
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              if (profileData.heightController.text.isEmpty) {
                                profileData.selectedUnit = HeightUnit.ft;
                              } else {
                                profileData.selectedUnit = HeightUnit.ft;
                                log("message--------------${profileData.heightController.text}");
                                profileData.checkHeightUnit();
                              }
                              profileData.heightUnit =
                                  AppLocalizations.of(context)?.ft ?? "ft";
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.all(10.0),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                color: profileData.selectedUnit == HeightUnit.ft
                                    ? kRedE9
                                    : kGrayD9,
                              ),
                              color: kPureWhite,
                            ),
                            child: const Center(
                                child: Text('ft',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 16))),
                          ),
                        ),
                      ),
                      widthGap(10.0),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (profileData.heightController.text.isEmpty) {
                              profileData.selectedUnit = HeightUnit.cm;
                              profileData.checkHeightUnit();
                            } else {
                              profileData.selectedUnit = HeightUnit.cm;
                              profileData.checkHeightUnit();
                            }
                          });
                          profileData.heightUnit =
                              AppLocalizations.of(context)?.cm ?? "cm";
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: profileData.selectedUnit == HeightUnit.cm
                                  ? kRedE9
                                  : kGrayD9,
                            ),
                            color: kPureWhite,
                          ),
                          child: Center(
                              child: Text(
                                  AppLocalizations.of(context)?.cm ?? 'cm',
                                  style: const TextStyle(fontSize: 16))),
                        ),
                      ),
                    ],
                  ),
                  heightGap(5.0),
                  Text(
                    AppLocalizations.of(context)?.weight ?? "Weight",
                    style: kRegularTextStyle.copyWith(fontSize: 13),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          width: 200,
                          child: OutlineInputField(
                            hintText:
                                profileData.selectedWeightUnit == WeightUnit.kg
                                    ? AppLocalizations.of(context)
                                            ?.please_select_weight_in_kg ??
                                        "Please Select weight in kg"
                                    : AppLocalizations.of(context)
                                            ?.please_select_weight_in_pound ??
                                        "Please Select weight in pound",
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp("[0-9.]"))
                            ],
                            keyboardType: TextInputType.number,
                            controller: profileData.weightController,
                            onTap: profileData.selectedWeightUnit ==
                                    WeightUnit.kg
                                ? () {
                                    FocusScope.of(context)
                                        .requestFocus(FocusNode());
                                    showCupertinoModalPopup(
                                        context: context,
                                        builder: (context) {
                                          return Material(
                                            child: SizedBox(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Container(
                                                    height: 200,
                                                    color: kBackground,
                                                    child: Row(
                                                      children: [
                                                        Expanded(
                                                          flex: 3,
                                                          child:
                                                              CupertinoPicker(
                                                            itemExtent: 32.0,
                                                            onSelectedItemChanged:
                                                                (int index) {
                                                              print(index);
                                                              setState(() {
                                                                profileData.kg =
                                                                    (index);
                                                                profileData
                                                                        .weightController
                                                                        .text =
                                                                    '${profileData.kg}';
                                                              });
                                                            },
                                                            children:
                                                                List.generate(
                                                                    100,
                                                                    (index) {
                                                              return Center(
                                                                child: Text(
                                                                    '$index'),
                                                              );
                                                            }),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Center(
                                                            child: Text(
                                                              AppLocalizations.of(
                                                                          context)
                                                                      ?.kg ??
                                                                  'kg',
                                                              style:
                                                                  const TextStyle(
                                                                decoration:
                                                                    TextDecoration
                                                                        .none,
                                                                fontSize: 16,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    height: 30,
                                                  ),
                                                  // const Spacer(),
                                                  Padding(
                                                    padding: const EdgeInsets
                                                            .symmetric(
                                                            horizontal: 20,
                                                            vertical: 20)
                                                        .copyWith(top: 8),
                                                    child: Button(
                                                      onTap: () {
                                                        Navigator.pop(context);
                                                      },
                                                      buttonText:
                                                          AppLocalizations.of(
                                                                      context)
                                                                  ?.update ??
                                                              "Update",
                                                      // width: MediaQuery.of(context).size.width / 3,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        });
                                  }
                                : null,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (profileData.weightController.text.isEmpty) {
                              profileData.selectedWeightUnit = WeightUnit.kg;
                            } else {
                              profileData.selectedWeightUnit = WeightUnit.kg;
                              profileData.checkWeightUnit();
                            }
                          });
                          profileData.weightUnit =
                              AppLocalizations.of(context)?.kg ?? "kg";
                        },
                        child: Container(
                          margin: const EdgeInsets.all(10.0),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: profileData.selectedWeightUnit ==
                                      WeightUnit.kg
                                  ? kRedE9
                                  : kGrayD9,
                            ),
                            color: kPureWhite,
                          ),
                          child: Center(
                            child: Text(
                                AppLocalizations.of(context)?.kg ?? 'kg',
                                style: const TextStyle(fontSize: 16)),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          log("message-------------${profileData.weightController.text}");
                          setState(() {
                            if (profileData.weightController.text.isEmpty) {
                              profileData.selectedWeightUnit = WeightUnit.lb;
                            } else {
                              profileData.selectedWeightUnit = WeightUnit.lb;
                              profileData.checkWeightUnit();
                            }
                          });
                          profileData.weightUnit =
                              AppLocalizations.of(context)?.lb ?? "lb";
                        },
                        child: Container(
                          margin: const EdgeInsets.all(10.0),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: profileData.selectedWeightUnit ==
                                      WeightUnit.lb
                                  ? kRedE9
                                  : kGrayD9,
                            ),
                            color: kPureWhite,
                          ),
                          child: Center(
                            child: Text(
                                AppLocalizations.of(context)?.lb ?? 'lb',
                                style: const TextStyle(fontSize: 16)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  heightGap(15.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)?.marital_status ??
                            'Marital Status',
                        style: kRegularTextStyle.copyWith(fontSize: 13),
                      ),
                      heightGap(4.0),
                      profileData.allMaritalList.isNotEmpty
                          ? CustomDropDown(
                              items: profileData.allMaritalList,
                              hintText: AppLocalizations.of(context)
                                      ?.select_marital ??
                                  "Select Marital",
                              controller: profileData.maritalController,
                              onChanged: (value) {
                                int index = profileData.maritalList.indexWhere(
                                    (element) => element.name == value);
                                if (index >= 0) {
                                  log(profileData.maritalList[index].id ?? "");
                                  log(profileData.maritalList[index].name ??
                                      "");
                                  profileData.selectedMaritalId =
                                      profileData.maritalList[index].id ?? "";
                                  log(profileData.selectedMaritalId ?? "");
                                }
                                setState(() {});
                              })
                          : const SizedBox.shrink(),
                    ],
                  ),
                  heightGap(15.0),
                  widthGap(16.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)?.looking_for_ ??
                            'Looking For',
                        style: kRegularTextStyle.copyWith(fontSize: 13),
                      ),
                      heightGap(4.0),
                      profileData.allLookingForList.isNotEmpty
                          ? CustomDropDown(
                              items: profileData.allLookingForList,
                              hintText: AppLocalizations.of(context)
                                      ?.select_looking ??
                                  "Select Looking",
                              controller: profileData.selectLooking,
                              onChanged: (value) {
                                int index = profileData.lookingforList
                                    .indexWhere(
                                        (element) => element.name == value);
                                if (index >= 0) {
                                  log(profileData.lookingforList[index].id ??
                                      "");
                                  log(profileData.lookingforList[index].name ??
                                      "");
                                  profileData.selectedLookingID =
                                      profileData.lookingforList[index].id ??
                                          "";
                                  log(profileData.selectedLookingID ?? "");
                                }
                              })
                          : const SizedBox.shrink(),
                    ],
                  ),
                  heightGap(15.0),
                  Text(
                    AppLocalizations.of(context)?.religious_belief ??
                        'Religious Belief',
                    style: kRegularTextStyle.copyWith(fontSize: 13),
                  ),
                  heightGap(4.0),
                  profileData.allReligionList.isNotEmpty
                      ? CustomDropDown(
                          items: profileData.allReligionList,
                          hintText:
                              AppLocalizations.of(context)?.select_religious ??
                                  "Select Religious",
                          controller: profileData.religionController,
                          onChanged: (value) {
                            int index = profileData.religionList
                                .indexWhere((element) => element.name == value);
                            if (index >= 0) {
                              log(profileData.religionList[index].id ?? "");
                              log(profileData.religionList[index].name ?? "");
                              profileData.selectedReligionId =
                                  profileData.religionList[index].id ?? "";
                              log(profileData.selectedReligionId ?? "");
                            }
                          })
                      : const SizedBox.shrink(),
                  heightGap(20.0),
                  Row(
                    children: [
                      const Icon(Icons.circle, color: kRedDE, size: 12),
                      kWidthGap(8.0),
                      Text(
                        AppLocalizations.of(context)?.professional_details ??
                            "Professional Details",
                        style: kBoldTextStyle.copyWith(
                            fontSize: 16.0, color: kRedDE),
                      ),
                    ],
                  ),
                  heightGap(15.0),
                  Text(
                    AppLocalizations.of(context)?.education_qualification ??
                        'Educational Qualification',
                    style: kRegularTextStyle.copyWith(fontSize: 13),
                  ),
                  heightGap(4.0),
                  profileData.allQualificationList.isNotEmpty
                      ? CustomDropDown(
                          items: profileData.allQualificationList,
                          hintText: AppLocalizations.of(context)
                                  ?.select_qualification ??
                              "Select Qualification",
                          controller: profileData.qualificationController,
                          onChanged: (value) {
                            int index = profileData.qualificationList
                                .indexWhere((element) => element.name == value);
                            if (index >= 0) {
                              log(profileData.qualificationList[index].id ??
                                  "");
                              log(profileData.qualificationList[index].name ??
                                  "");
                              profileData.selectedQualificationId =
                                  profileData.qualificationList[index].id ?? "";
                              log(profileData.selectedQualificationId ?? "");
                            }
                            setState(() {});
                          })
                      : const SizedBox.shrink(),
                  heightGap(15.0),
                  Text(
                    AppLocalizations.of(context)?.profession ?? 'Profession',
                    style: kRegularTextStyle.copyWith(fontSize: 13),
                  ),
                  heightGap(4.0),
                  profileData.allProfessionList.isNotEmpty
                      ? CustomDropDown(
                          items: profileData.allProfessionList,
                          hintText:
                              AppLocalizations.of(context)?.select_profession ??
                                  "Select Profession",
                          controller: profileData.professionController,
                          onChanged: (value) {
                            int index = profileData.professionList
                                .indexWhere((element) => element.name == value);
                            if (index >= 0) {
                              log(profileData.professionList[index].id ?? "");
                              log(profileData.professionList[index].name ?? "");
                              profileData.selectedProfessionId =
                                  profileData.professionList[index].id ?? "";
                              log(profileData.selectedProfessionId ?? "");
                            }
                            setState(() {});
                          })
                      : const SizedBox.shrink(),
                  heightGap(20.0),
                  Row(
                    children: [
                      const Icon(Icons.circle, color: kRedDE, size: 12),
                      kWidthGap(8.0),
                      Text(
                        AppLocalizations.of(context)?.other_details ??
                            "Other Details",
                        style: kBoldTextStyle.copyWith(
                            fontSize: 16.0, color: kRedDE),
                      ),
                    ],
                  ),
                  heightGap(8.0),
                  Text(
                    AppLocalizations.of(context)?.location ?? "Loaction",
                    style: kRegularTextStyle.copyWith(fontSize: 13),
                  ),
                  heightGap(4.0),
                  OutlineInputField(
                    readOnly: true,
                    onTap: () async {
                      final res = await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const AutoCompleteScreen()));
                      print("object :: $res");
                      if (res != null) {
                        profileData.latitude = res['latitude'].toString();
                        profileData.longitude = res['longitude'].toString();
                        profileData.addressController.text = res['address'];
                        profileData.country = res['country'];

                        setState(() {});
                      }
                    },
                    hintText: AppLocalizations.of(context)?.enter_location ??
                        "Enter location",
                    controller: profileData.addressController,
                  ),
                  heightGap(16.0),
                  Text(
                    AppLocalizations.of(context)?.bio ?? "Bio",
                    style: kRegularTextStyle.copyWith(fontSize: 13),
                  ),
                  heightGap(4.0),
                  Container(
                    // height: 48.0,
                    padding: const EdgeInsets.all(5.0),
                    decoration: BoxDecoration(
                      color: kPureWhite,
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: kGrayD9,
                        width: 1.0,
                      ),
                    ),
                    child: TextField(
                      maxLines: 5,
                      controller: profileData.bioController,
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)?.enter_bio ??
                            "Enter Bio....",
                        focusColor: kGrayD9,
                        hintStyle: kRegularTextStyle.copyWith(
                          fontSize: 14.0,
                          color: kGray68,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 10),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  heightGap(40),
                  Button(
                      onTap: () async {
                        // await profileTagApi();
                        if (profileData.userGmail !=
                                profileData.emailController.text &&
                            !profileData.isEmailVerified) {
                          Fluttertoast.showToast(
                              msg:
                                  'Please verify your email address for update');
                          return;
                        }
                        profileData.updateProfileApi();
                      },
                      buttonText: AppLocalizations.of(context)?.save ?? "Save"),
                ],
              ),
            ),
          ),
        ),
      ));
    });
  }
}
