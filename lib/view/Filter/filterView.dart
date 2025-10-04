import 'dart:developer';

import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/Provider/FilterProvider.dart';
import 'package:cherlish/utils/app_images.dart';
import 'package:cherlish/view/Subscription/subscription_view.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:cherlish/widget/outline_input_filed.dart';
import 'package:cherlish/widget/text_widget.dart';
import 'package:cherlish/widget/upgradeSub.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../Loaction/auto_complete.dart';
import '../../main.dart';
import '../../utils/app_colors.dart';
import '../../utils/text_style.dart';
import '../../widget/custom_drop.dart';
import '../../widget/range_selector.dart';

class FilterView extends StatefulWidget {
  const FilterView({super.key});

  @override
  State<FilterView> createState() => _FilterViewState();
}

class _FilterViewState extends State<FilterView> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FilterProvider>(builder: (context, filterValue, child) {
      print("filterValue.isLoading is ${filterValue.isLoading}");
      return Scaffold(
        backgroundColor: kBackground,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: kRedDE,
          title: Row(
            children: [
              InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(Icons.arrow_back)),
              widthGap(10.0),
              TextWidget(
                text: AppLocalizations.of(context)?.filter ?? "Filter",
                color: kPureWhite,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: filterValue.isLoading
              ? Padding(
                  padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.30),
                  child: Center(
                    child: SizedBox(
                      child: Lottie.asset(kNoData),
                    ),
                  ),
                )
              : Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.only(
                            right: 16.0, left: 16.0, top: 8.0, bottom: 8.0),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            color: kPureWhite,
                            border: Border.all(color: kGrayA7)),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  text: AppLocalizations.of(context)?.age ??
                                      "Age",
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                                TextWidget(
                                  text:
                                      "${filterValue.ageRangeValues.start.toInt()} - ${filterValue.ageRangeValues.end.toInt()} ${AppLocalizations.of(context)?.year ?? ""}",
                                  fontSize: 15,
                                  color: kRedDE,
                                  fontWeight: FontWeight.w400,
                                )
                              ],
                            ),
                            Center(
                                child: SliderTheme(
                              data: SliderThemeData(
                                trackHeight: 4,
                                activeTrackColor: kRedDE,
                                inactiveTrackColor: kRedFB9,
                                disabledActiveTrackColor: Colors.grey,
                                disabledInactiveTrackColor:
                                    Colors.grey.withOpacity(0.5),
                                activeTickMarkColor: Colors.white,
                                inactiveTickMarkColor: Colors.white60,
                                disabledActiveTickMarkColor: Colors.black26,
                                disabledInactiveTickMarkColor: Colors.black12,
                                rangeTickMarkShape:
                                    const RoundRangeSliderTickMarkShape(
                                  tickMarkRadius: 5,
                                ),
                                thumbColor: kRedDE,
                                rangeThumbShape:
                                    const RoundRangeSliderThumbShape(
                                  enabledThumbRadius: 15,
                                ),
                              ),
                              child: RangeSlider(
                                min: 18.0,
                                max: 70,
                                overlayColor: WidgetStateProperty.all(kRedE9),
                                values: filterValue.ageRangeValues,
                                onChangeEnd: (values) {},
                                onChangeStart: (values) {},
                                onChanged: (values) {
                                  print("chaged value is $values");
                                  setState(() {
                                    filterValue.ageRangeValues = values;
                                  });
                                },
                              ),
                            ))
                          ],
                        ),
                      ),
                      heightGap(15.0),
                      TextWidget(
                        text: AppLocalizations.of(context)?.location ??
                            "Location",
                        fontWeight: FontWeight.w400,
                        fontSize: 13.0,
                        color: kBlack,
                      ),
                      heightGap(5.0),
                      OutlineInputField(
                        readOnly: true,
                        onTap: (sp?.getBool(LocalConfig.isPremium) ?? false)
                            ? () async {
                                final res = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const AutoCompleteScreen()));
                                print("object :: $res");
                                if (res != null) {
                                  filterValue.latitude =
                                      res['latitude'].toString();
                                  filterValue.longitude =
                                      res['longitude'].toString();
                                  filterValue.locationController.text =
                                      res['address'];
                                }
                              }
                            : () {
                                showDialog(
                                    context: navigator.currentContext!,
                                    builder: (BuildContext context) {
                                      return UpgradeDialog(
                                        titleWidget: Image.asset(kLogout,
                                            width: 100, height: 100),
                                        message: AppLocalizations.of(context)
                                                ?.your_free_plan_is_expired ??
                                            "Your free plan is expire please update plan",
                                        messageStyle:
                                            kRegularTextStyle.copyWith(
                                                color: kBlack12, fontSize: 16),
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      SubscriptionView(
                                                        comeTo: "Profile",
                                                      )));
                                        },
                                      );
                                    });
                              },
                        hintText:
                            AppLocalizations.of(context)?.enter_location ??
                                "Enter location",
                        controller: filterValue.locationController,
                      ),
                      heightGap(15.0),
                      Container(
                        padding: const EdgeInsets.only(
                            right: 16.0, left: 16.0, top: 8.0, bottom: 8.0),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            color: kPureWhite,
                            border: Border.all(color: kGrayA7)),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  text: AppLocalizations.of(context)?.height ??
                                      "Height",
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                                TextWidget(
                                  text:
                                      "${filterValue.heightRangeValues.start.toStringAsFixed(1)} - ${filterValue.heightRangeValues.end.toStringAsFixed(1)} CM",
                                  fontSize: 15,
                                  color: kRedDE,
                                  fontWeight: FontWeight.w400,
                                )
                              ],
                            ),
                            RangeSliderExample(
                              values: filterValue.heightRangeValues,
                              onChanged: (values) {
                                print('onChanged');
                                setState(() {
                                  filterValue.heightRangeValues = values;
                                });
                              },
                              onChangeEnd: (values) {
                                print('onChangedEnd');
                              },
                              onChangeStart: (values) {
                                print('onChangedEnd');
                              },
                            ),
                          ],
                        ),
                      ),
                      heightGap(15.0),
                      widthGap(16.0),
                      Text(
                        AppLocalizations.of(context)?.looking_for ??
                            'Looking for',
                        style: kRegularTextStyle.copyWith(fontSize: 13),
                      ),
                      heightGap(4.0),
                      filterValue.allLookingForList.isNotEmpty
                          ? CustomDropDown(
                              items: filterValue.allLookingForList,
                              hintText: AppLocalizations.of(context)
                                      ?.select_looking ??
                                  "Select Looking",
                              controller: filterValue.selectLooking,
                              onChanged: (value) {
                                int index = filterValue.lookingforList
                                    .indexWhere(
                                        (element) => element.name == value);
                                if (index >= 0) {
                                  log(filterValue.lookingforList[index].id ??
                                      "");
                                  log(filterValue.lookingforList[index].name ??
                                      "");
                                  filterValue.selectedLookingID =
                                      filterValue.lookingforList[index].id;
                                  log(filterValue.selectedLookingID ?? "");
                                }
                              })
                          : const SizedBox.shrink(),
                      heightGap(15.0),
                      Text(
                        AppLocalizations.of(context)?.education_qualification ??
                            'Educational Qualification',
                        style: kRegularTextStyle.copyWith(fontSize: 13),
                      ),
                      heightGap(4.0),
                      filterValue.allQualificationList.isNotEmpty
                          ? CustomDropDown(
                              items: filterValue.allQualificationList,
                              hintText: AppLocalizations.of(context)
                                      ?.select_qualification ??
                                  "Select Qualification",
                              controller: filterValue.qualificationController,
                              onChanged: (value) {
                                int index = filterValue.qualificationList
                                    .indexWhere(
                                        (element) => element.name == value);
                                if (index >= 0) {
                                  log(filterValue.qualificationList[index].id ??
                                      "");
                                  log(filterValue
                                          .qualificationList[index].name ??
                                      "");
                                  filterValue.selectedQualificationId =
                                      filterValue.qualificationList[index].id;
                                  log(filterValue.selectedQualificationId ??
                                      "");
                                }
                              })
                          : const SizedBox.shrink(),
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
                          filterValue.allMaritalList.isNotEmpty
                              ? CustomDropDown(
                                  items: filterValue.allMaritalList,
                                  hintText: AppLocalizations.of(context)
                                          ?.select_marital ??
                                      "Select Marital",
                                  controller: filterValue.maritalController,
                                  onChanged: (value) {
                                    int index = filterValue.maritalList
                                        .indexWhere(
                                            (element) => element.name == value);
                                    if (index >= 0) {
                                      log(filterValue.maritalList[index].id ??
                                          "");
                                      log(filterValue.maritalList[index].name ??
                                          "");
                                      filterValue.selectedMaritalId =
                                          filterValue.maritalList[index].id;
                                      log(filterValue.selectedMaritalId ?? "");
                                    }
                                  })
                              : const SizedBox.shrink(),
                        ],
                      ),
                      heightGap(16.0),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)?.religious_belief ??
                                'Religious Belief',
                            style: kRegularTextStyle.copyWith(fontSize: 13),
                          ),
                          heightGap(4.0),
                          filterValue.allReligionList.isNotEmpty
                              ? CustomDropDown(
                                  items: filterValue.allReligionList,
                                  hintText: AppLocalizations.of(context)
                                          ?.select_religious ??
                                      "Select Religious",
                                  controller: filterValue.religionController,
                                  onChanged: (value) {
                                    int index = filterValue.religionList
                                        .indexWhere(
                                            (element) => element.name == value);
                                    if (index >= 0) {
                                      log(filterValue.religionList[index].id ??
                                          "");
                                      log(filterValue
                                              .religionList[index].name ??
                                          "");
                                      filterValue.selectedReligionId =
                                          filterValue.religionList[index].id;
                                      log(filterValue.selectedReligionId ?? "");
                                    }
                                  })
                              : const SizedBox.shrink(),
                        ],
                      ),
                      heightGap(15.0),
                    ],
                  ),
                ),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Button(
              onTap: () {
                filterValue.updateIsFIlterApplied(true);
                filterValue.getUsersList();
              },
              buttonText:
                  AppLocalizations.of(context)?.show_results ?? "Show results"),
        ),
      );
    });
  }

  @override
  void initState() {
    context.read<FilterProvider>().callAllCategory();

    super.initState();
  }
}
