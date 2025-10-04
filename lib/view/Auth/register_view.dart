import 'dart:developer';

import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../Provider/registerProvider.dart';
import '../../utils/app_images.dart';
import '../../utils/size_gap.dart';
import '../../utils/text_style.dart';
import '../../widget/button.dart';
import '../../widget/custom_drop.dart';
import '../../widget/outline_input_filed.dart';
import '../../widget/progress_bar.dart';
import '../../widget/text_widget.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child:
          Consumer<RegisterProvider>(builder: (context, registerValue, child) {
        return Scaffold(
          backgroundColor: kBackground,
          body: SingleChildScrollView(
            // physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: registerValue.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).maybePop();
                          },
                          child: Image.asset(
                            kBackLogo,
                            scale: 5,
                          ),
                        ),
                        const Spacer(),
                        Image.asset(
                          kAppRedLogo,
                          scale: 6,
                        ),
                        const Spacer(),
                      ],
                    ),
                    RichText(
                      text: TextSpan(
                          text: "4",
                          style: kRegularTextStyle.copyWith(
                              color: kRedDE, fontSize: 20),
                          children: [
                            TextSpan(
                                text: "/7",
                                style: kRegularTextStyle.copyWith(
                                    color: kBlack12, fontSize: 20))
                          ]),
                    ),
                    kHeightGap(16.0),
                    progressBar(0.5),
                    kHeightGap(20.0),
                    Text(
                        AppLocalizations.of(context)?.your_basic_details ??
                            "Your basic details",
                        style: kRegularTextStyle.copyWith(
                            fontSize: 24, color: kRedDE)),
                    kHeightGap(20.0),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.of(context)?.first_Name ??
                                    'First Name',
                                style: kRegularTextStyle.copyWith(fontSize: 13),
                              ),
                              kHeightGap(4.0),
                              OutlineInputField(
                                controller: registerValue.firstName,
                                hintText: AppLocalizations.of(context)
                                        ?.enter_first_fame ??
                                    "Enter first name",
                                inputFormatters: <TextInputFormatter>[
                                  UpperCaseTextFormatter()
                                ],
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
                                  'Last Name',
                              style: kRegularTextStyle.copyWith(fontSize: 13),
                            ),
                            kHeightGap(4.0),
                            OutlineInputField(
                              controller: registerValue.lastName,
                              hintText: AppLocalizations.of(context)
                                      ?.enter_last_fame ??
                                  "Enter last name",
                              inputFormatters: <TextInputFormatter>[
                                UpperCaseTextFormatter()
                              ],
                            ),
                          ],
                        ))
                      ],
                    ),
                    heightGap(16.0),
                    Text(
                      AppLocalizations.of(context)?.email ?? 'Email',
                      style: kRegularTextStyle.copyWith(fontSize: 13),
                    ),
                    kHeightGap(4.0),
                    OutlineInputField(
                      controller: registerValue.emailAddress,
                      hintText: AppLocalizations.of(context)?.enter_email ??
                          "Enter email address",
                      keyboardType: TextInputType.emailAddress,
                    ),
                    heightGap(16.0),
                    Text(
                      AppLocalizations.of(context)?.gender ?? 'Gender',
                      style: kRegularTextStyle.copyWith(fontSize: 13),
                    ),
                    heightGap(4.0),
                    registerValue.allGenderList.isNotEmpty
                        ? CustomDropDown(
                            items: registerValue.allGenderList,
                            hintText:
                                AppLocalizations.of(context)?.select_gender ??
                                    "Select Gender",
                            controller: registerValue.selectGender,
                            onChanged: (value) {
                              int index = registerValue.genderList.indexWhere(
                                  (element) => element.name == value);
                              if (index >= 0) {
                                registerValue.selectedGenderID =
                                    registerValue.genderList[index].id ?? "";
                              }
                              setState(() {});
                            })
                        : const SizedBox.shrink(),
                    heightGap(16.0),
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
                            initialEntryMode: DatePickerEntryMode.calendarOnly,
                            context: context,
                            initialDate: DateTime(currentDate.year - 18,
                                currentDate.month, currentDate.day),
                            firstDate: DateTime(1950, 1),
                            lastDate: DateTime(currentDate.year - 18,
                                currentDate.month, currentDate.day),
                            builder: (context, picker) {
                              return Theme(
                                data: ThemeData.dark().copyWith(
                                    colorScheme: ColorScheme.dark(
                                      primary: kRedDE,
                                      onPrimary: kWhite,
                                      surface: Colors.grey.shade200,
                                      onSurface: Colors.black,
                                    ),
                                    textTheme: const TextTheme(
                                      titleSmall:
                                          TextStyle(color: Colors.black),
                                      bodyLarge: TextStyle(color: Colors.black),
                                    ), dialogTheme: DialogThemeData(backgroundColor: kWhite)),
                                child: picker!,
                              );
                            }).then((date) {
                          if (date != null) {
                            setState(() {
                              registerValue.selectedDate =
                                  date.toIso8601String();
                              var myFormat =
                                  DateFormat('yyyy-MM-dd').format(date);
                              registerValue.dateController.text = myFormat;
                              log("data----------->${date.toIso8601String()}");
                            });
                          }
                        });
                      },
                      readOnly: true,
                      hintText: AppLocalizations.of(context)?.select_dob ??
                          "Select DOB",
                      controller: registerValue.dateController,
                      suffix: const Icon(
                        Icons.calendar_month,
                        color: kGray68,
                      ),
                    ),
                    heightGap(16.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context)
                                  ?.religious_belief_optional ??
                              'Religious Belief (Optional)',
                          style: kRegularTextStyle.copyWith(fontSize: 13),
                        ),
                        heightGap(4.0),
                        registerValue.allReligionList.isNotEmpty
                            ? CustomDropDown(
                                items: registerValue.allReligionList,
                                hintText: AppLocalizations.of(context)
                                        ?.select_religious_belief_optional ??
                                    "Select Religious (Optional)",
                                controller: registerValue.religionController,
                                onChanged: (value) {
                                  int index = registerValue.religionList
                                      .indexWhere(
                                          (element) => element.name == value);
                                  if (index >= 0) {
                                    log(registerValue.religionList[index].id ??
                                        "");
                                    log(registerValue
                                            .religionList[index].name ??
                                        "");
                                    registerValue.selectedReligionId =
                                        registerValue.religionList[index].id ??
                                            "";
                                    log(registerValue.selectedReligionId ?? "");
                                  }
                                  setState(() {});
                                })
                            : const SizedBox.shrink(),
                      ],
                    ),
                    heightGap(16.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context)
                                  ?.marital_status_optional ??
                              'Marital Status (Optional)',
                          style: kRegularTextStyle.copyWith(fontSize: 13),
                        ),
                        heightGap(4.0),
                        registerValue.allMaritalList.isNotEmpty
                            ? CustomDropDown(
                                items: registerValue.allMaritalList,
                                hintText: AppLocalizations.of(context)
                                        ?.select_marital_status_optional ??
                                    "Select Marital (Optional)",
                                controller: registerValue.maritalController,
                                onChanged: (value) {
                                  int index = registerValue.maritalList
                                      .indexWhere(
                                          (element) => element.name == value);
                                  if (index >= 0) {
                                    log(registerValue.maritalList[index].id ??
                                        "");
                                    log(registerValue.maritalList[index].name ??
                                        "");
                                    registerValue.selectedMaritalId =
                                        registerValue.maritalList[index].id ??
                                            "";
                                    log(registerValue.selectedMaritalId ?? "");
                                  }
                                  setState(() {});
                                })
                            : const SizedBox.shrink(),
                      ],
                    ),
                    heightGap(16.0),
                    TextWidget(
                      text: AppLocalizations.of(context)?.height ?? "Height",
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                    heightGap(5.0),
                    Row(
                      children: [
                        SizedBox(
                          width: 200,
                          child: OutlineInputField(
                            hintText:
                                registerValue.selectedUnit == HeightUnit.ft
                                    ? AppLocalizations.of(context)
                                            ?.please_select_height_in_ft ??
                                        "Please Select height in ft"
                                    : AppLocalizations.of(context)
                                            ?.please_select_height_in_cm ??
                                        "Please Select height in cm",
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp("[0-9.]"))
                            ],
                            keyboardType: TextInputType.number,
                            controller: registerValue.heightController,
                            onTap: registerValue.selectedUnit == HeightUnit.ft
                                ? () {
                                    FocusScope.of(context)
                                        .requestFocus(FocusNode());
                                    showCupertinoModalPopup(
                                        context: context,
                                        builder: (context) {
                                          return Material(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 15),
                                                  child: Container(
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
                                                              log("${index + 1}");
                                                              setState(() {
                                                                registerValue
                                                                        .ft =
                                                                    (index + 1);
                                                                registerValue
                                                                        .heightController
                                                                        .text =
                                                                    "${registerValue.ft}' ${registerValue.inches}\"";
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
                                                                registerValue
                                                                        .inches =
                                                                    (index);
                                                                registerValue
                                                                        .heightController
                                                                        .text =
                                                                    "${registerValue.ft}' ${registerValue.inches}\"";
                                                                // registerValue.inchesToCm();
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
                                if (registerValue
                                    .heightController.text.isEmpty) {
                                  registerValue.selectedUnit = HeightUnit.ft;
                                } else {
                                  registerValue.selectedUnit = HeightUnit.ft;
                                  registerValue.checkHeightUnit();
                                }
                                registerValue.heightUnit =
                                    AppLocalizations.of(context)?.ft ?? "ft";
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.all(10.0),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                  color: registerValue.selectedUnit ==
                                          HeightUnit.ft
                                      ? kRedE9
                                      : kGrayD9,
                                ),
                                color: kPureWhite,
                              ),
                              child: Center(
                                  child: Text(
                                      AppLocalizations.of(context)?.ft ?? 'ft',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontSize: 16))),
                            ),
                          ),
                        ),
                        widthGap(10.0),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              if (registerValue.heightController.text.isEmpty) {
                                registerValue.selectedUnit = HeightUnit.cm;
                              } else {
                                registerValue.selectedUnit = HeightUnit.cm;
                                registerValue.checkHeightUnit();
                              }
                            });
                            registerValue.heightUnit =
                                AppLocalizations.of(context)?.cm ?? "cm";
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                color:
                                    registerValue.selectedUnit == HeightUnit.cm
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
                    heightGap(16.0),
                    TextWidget(
                      text: AppLocalizations.of(context)?.weight ?? "Weight",
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                    heightGap(5.0),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            width: 200,
                            child: OutlineInputField(
                              hintText: registerValue.selectedWeightUnit ==
                                      WeightUnit.kg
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
                              controller: registerValue.weightController,
                              onTap: registerValue.selectedWeightUnit ==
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
                                                  mainAxisSize:
                                                      MainAxisSize.min,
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
                                                                  registerValue
                                                                          .kg =
                                                                      (index);
                                                                  registerValue
                                                                          .weightController
                                                                          .text =
                                                                      '${registerValue.kg}';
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
                                                          Navigator.pop(
                                                              context);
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
                              if (registerValue.weightController.text.isEmpty) {
                                registerValue.selectedWeightUnit =
                                    WeightUnit.kg;
                              } else {
                                registerValue.selectedWeightUnit =
                                    WeightUnit.kg;
                                registerValue.checkWeightUnit();
                              }
                            });
                            registerValue.weightUnit =
                                AppLocalizations.of(context)?.kg ?? "kg";
                          },
                          child: Container(
                            margin: const EdgeInsets.all(10.0),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                color: registerValue.selectedWeightUnit ==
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
                            log("message-------------${registerValue.weightController.text}");
                            setState(() {
                              if (registerValue.weightController.text.isEmpty) {
                                registerValue.selectedWeightUnit =
                                    WeightUnit.lb;
                              } else {
                                registerValue.selectedWeightUnit =
                                    WeightUnit.lb;
                                registerValue.checkWeightUnit();
                              }
                            });
                            registerValue.weightUnit =
                                AppLocalizations.of(context)?.lb ?? "lb";
                          },
                          child: Container(
                            margin: const EdgeInsets.all(10.0),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                color: registerValue.selectedWeightUnit ==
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
                    Container(
                      color: kBackground,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Button(
                          onTap: () async {
                            await registerValue.registerApi();
                          },
                          buttonText:
                              AppLocalizations.of(context)?.next ?? "Next"),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<Progress>().setProgresss = 4 / 7;
    }).then((value) async {
      await context.read<RegisterProvider>().callAllCategory();
    });
  }
}
