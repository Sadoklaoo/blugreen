// ignore_for_file: unrelated_type_equality_checks, invalid_use_of_protected_member

import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/custom_widgets.dart';
import 'package:bluegreen/src/widgets/multi_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:bluegreen/src/widgets/custom_app_bar.dart';
import 'filtre_controller.dart';

class FiltreScreen extends StatelessWidget {
  FiltreScreen({
    Key? key,
  }) : super(key: key);
  final controller = Get.find<FiltreController>();

  openBottomSheetCategorie() {
    Get.bottomSheet(buildBottomSheetContainerCategories(),
        isScrollControlled: true);
  }

  openBottomSheetMarque() {
    Get.bottomSheet(buildBottomSheetContainerMarques(),
        isScrollControlled: true);
  }

  openBottomSheetPays() {
    Get.bottomSheet(buildBottomSheetContainerPays(), isScrollControlled: true);
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "filtre".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              trailingIcon: '',
              leadingPressed: () {
                Navigator.pop(context);
              },
              trailingPressed: () {},
              buildAccount: false,
              isPinned: true,
            ),
            SliverFillRemaining(
              hasScrollBody: true,
              child: Container(
                decoration: const BoxDecoration(
                    color: ThemeColors.whiteColor,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30)),
                    boxShadow: [
                      BoxShadow(
                          color: ThemeColors.blackColor,
                          spreadRadius: 0.2,
                          blurRadius: 0.18,
                          offset: Offset(0, 1))
                    ]),
                width: width,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.0.w),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 30.h,
                        ),
                        Text(
                          'Catégories',
                          style: filtreTitle,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Obx(
                          () => buildDropdownButton(
                              controller.selectedCategorie != ""
                                  ? controller.selectedCategorie.value
                                  : "Exp: Soins Visage",
                              openBottomSheetCategorie),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Text(
                          'Valeurs',
                          style: filtreTitle,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        buildChipsValues(),
                        SizedBox(
                          height: 20.h,
                        ),
                        Text(
                          'Marge de prix',
                          style: filtreTitle,
                        ),
                        SizedBox(
                          height: 30.h,
                        ),
                        buildRangePrice(),
                        SizedBox(
                          height: 10.h,
                        ),
                        Text(
                          'Destiné pour',
                          style: filtreTitle,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            buildSwitch("Homme", controller.forMen),
                            Padding(
                              padding: EdgeInsets.only(left: 30.0.w),
                              child: buildSwitch("Femme", controller.forWomen),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Text(
                          'Marques',
                          style: filtreTitle,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Obx(
                          () => buildDropdownButton(
                              controller.selectedMarques.isNotEmpty
                                  ? fromListToString(
                                      controller.selectedMarques.value)
                                  : "Choisir une marque",
                              openBottomSheetMarque),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Text(
                          'Pays de fabrication',
                          style: filtreTitle,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Obx(
                          () => buildDropdownButton(
                              controller.selectedNations.isNotEmpty
                                  ? fromCountryListToString(
                                      controller.selectedNations.value)
                                  : "Choisir un pays",
                              openBottomSheetPays),
                        ),
                        SizedBox(
                          height: 40.h,
                        ),
                        CustomWidget().buildSearchButton(
                            ThemeColors.primaryColor,
                            ThemeColors.whiteColor,
                            "Lancer",
                            "function"),
                        SizedBox(
                          height: 20.h,
                        ),
                        CustomWidget().buildSearchButton(
                            ThemeColors.imageGreyColor,
                            ThemeColors.textColor,
                            "Effacer mes choix",
                            "function"),
                        SizedBox(
                          height: 40.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String fromListToString(List list) {
    var finalString = "";
    for (var element in list) {
      if (list.last == element) {
        finalString += element;
      } else {
        finalString += element + ", ";
      }
    }

    return finalString;
  }

  String fromCountryListToString(List list) {
    var finalString = "";
    for (var element in list) {
      if (list.last == element) {
        finalString += element['name'];
      } else {
        finalString += element['name'] + ", ";
      }
    }

    return finalString;
  }

  buildDropdownButton(text, function) {
    return GestureDetector(
      onTap: function,
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(width: 1.0, color: ThemeColors.borderGreyColor),
            borderRadius: BorderRadius.circular(5.r)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
          child: Row(children: [
            Expanded(
              child: Text(
                text,
                style: editTextHint,
              ),
            ),
            SvgPicture.asset(
              "assets/icons/dropdown_icon.svg",
              color: ThemeColors.bottomInactiveColor,
            ),
          ]),
        ),
      ),
    );
  }

  buildChipsValues() {
    List<String> reportList = [
      "Naturel",
      "Cruelty free",
      "Bio",
      "Vegan",
      "Eco"
    ];
    return MultiSelectChip(reportList);
  }

  buildRangePrice() {
    return Obx(() => SliderTheme(
          data: SliderThemeData(
              trackHeight: 4.h,
              rangeThumbShape: RoundRangeSliderThumbShape(
                elevation: 2,
                enabledThumbRadius: 13.r,
              ),
              overlayColor: Colors.transparent,
              valueIndicatorTextStyle: chipUnselected,
              valueIndicatorColor: Colors.transparent),
          child: RangeSlider(
              activeColor: ThemeColors.primaryColor,
              inactiveColor: ThemeColors.softGreyColor,
              min: 0,
              max: 500,
              values: RangeValues(
                  controller.minRange.value, controller.maxRange.value),
              labels: RangeLabels(controller.startLabel.value + " DT",
                  controller.endLabel.value + " DT"),
              divisions: 250,
              onChanged: (values) {
                controller.minRange.value = values.start;
                controller.maxRange.value = values.end;
                controller.startLabel.value = values.start.round().toString();
                controller.endLabel.value = values.end.round().toString();
              }),
        ));
  }

  Widget buildSwitch(String name, RxBool rxBool) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SizedBox(
          child: Text(
            name,
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              color: ThemeColors.blackColor,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: CustomWidget().buildCupertinoSwitch(rxBool),
        ),
      ],
    );
  }

  buildBottomSheetContainerCategories() {
    return DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        builder: (_, ctr) => Container(
            decoration: BoxDecoration(
                color: ThemeColors.whiteColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10.r),
                    topRight: Radius.circular(10.r))),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
              child: ListView(
                controller: ctr,
                children: [
                  Center(
                    child: Text(
                      'Catégories',
                      style: filtreTitle,
                    ),
                  ),
                  SizedBox(
                    height: 40.h,
                  ),
                  Text(
                    'Soins Visage',
                    style: filterTitle,
                  ),
                  const Divider(),
                  SizedBox(
                    height: 10.h,
                  ),
                  buildList(controller.soinVisage),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    'Soins Corps',
                    style: filterTitle,
                  ),
                  const Divider(),
                  SizedBox(
                    height: 10.h,
                  ),
                  buildList(controller.soinCorps),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    'Soins Cheveux',
                    style: filterTitle,
                  ),
                  const Divider(),
                  SizedBox(
                    height: 10.h,
                  ),
                  buildList(controller.soinCheveux),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    'Bébé',
                    style: filterTitle,
                  ),
                  const Divider(),
                  SizedBox(
                    height: 10.h,
                  ),
                  buildList(controller.bebe),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    'Hygiene Intime',
                    style: filterTitle,
                  ),
                  const Divider(),
                  SizedBox(
                    height: 10.h,
                  ),
                  buildList(controller.hygieneIntime),
                ],
              ),
            )));
  }

  buildBottomSheetContainerMarques() {
    return DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.5,
        maxChildSize: 0.5,
        expand: true,
        builder: (_, ctr) => Container(
            decoration: BoxDecoration(
                color: ThemeColors.whiteColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10.r),
                    topRight: Radius.circular(10.r))),
            child: Padding(
              padding: EdgeInsets.only(top: 20.h),
              child: ListView(
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 20.h),
                    child: Center(
                      child: Text(
                        'Marques',
                        style: filtreTitle,
                      ),
                    ),
                  ),
                  ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 30.w),
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      controller: ctr,
                      itemCount: controller.marques.length,
                      itemBuilder: (BuildContext context, index) {
                        var item = controller.marques[index];

                        return Obx(() {
                          return CheckboxListTile(
                            title: Text(item),
                            secondary: Container(
                              width: 40.w,
                              height: 40.h,
                              decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  borderRadius: BorderRadius.circular(3.r),
                                  color: ThemeColors.primaryColor),
                              child: SvgPicture.asset(
                                'assets/icons/bg_icon.svg',
                                fit: BoxFit.scaleDown,
                              ),
                            ),
                            onChanged: (bool? value) {
                              if (value!) {
                                controller.selectedMarques.insert(
                                    controller.selectedMarques.length, item);
                              } else {
                                controller.selectedMarques.remove(item);
                              }
                            },
                            value: controller.selectedMarques.contains(item),
                          );
                        });
                      })
                ],
              ),
            )));
  }

  buildBottomSheetContainerPays() {
    return DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.5,
        maxChildSize: 0.5,
        expand: true,
        builder: (_, ctr) => Container(
            decoration: BoxDecoration(
                color: ThemeColors.whiteColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10.r),
                    topRight: Radius.circular(10.r))),
            child: Padding(
              padding: EdgeInsets.only(top: 20.h),
              child: ListView(
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 20.h),
                    child: Center(
                      child: Text(
                        'Pays de fabrication',
                        style: filtreTitle,
                      ),
                    ),
                  ),
                  ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 30.w),
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      controller: ctr,
                      itemCount: controller.nations.length,
                      itemBuilder: (BuildContext context, index) {
                        var item = controller.nations[index];

                        return Obx(() {
                          return CheckboxListTile(
                            title: Text(item["name"]),
                            secondary: Container(
                              width: 30.w,
                              height: 40.h,
                              decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  borderRadius: BorderRadius.circular(3.r),
                                  color: Colors.transparent),
                              child: SvgPicture.asset(
                                'icons/flags/svg/' + item["icon"],
                                package: 'country_icons',
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                            onChanged: (bool? value) {
                              if (value!) {
                                controller.selectedNations.insert(
                                    controller.selectedNations.length, item);
                              } else {
                                controller.selectedNations.remove(item);
                              }
                            },
                            value: controller.selectedNations.contains(item),
                          );
                        });
                      })
                ],
              ),
            )));
  }

  Widget buildList(List list) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      shrinkWrap: true,
      itemBuilder: ((context, index) {
        var item = list[index];
        return InkWell(onTap: () {
          controller.selectedCategorie.value = item;
          Navigator.pop(context);
        }, child: Obx(() {
          TextStyle style = controller.selectedCategorie.value == item
              ? filterSubTitleSelected
              : filterSubTitleUnselected;

          return Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: Text(
              item,
              style: style,
            ),
          );
        }));
      }),
    );
  }
}
