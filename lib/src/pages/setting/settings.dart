// ignore_for_file: import_of_legacy_library_into_null_safe, invalid_use_of_protected_member

import 'package:bluegreen/src/pages/setting/settings_controller.dart';
import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/widgets/custom_checkbox.dart';
import 'package:bluegreen/src/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';

import 'package:get/get.dart';
import 'package:bluegreen/src/widgets/custom_app_bar.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({
    Key? key,
  }) : super(key: key);
  final controller = Get.find<SettingsController>();

  openBottomSheet() {
    Get.bottomSheet(buildBottomSheetContainer(), isScrollControlled: true);
  }

  void _showMultiSelect(BuildContext context) async {
    await showModalBottomSheet(
      isScrollControlled: true, // required for min/max child size
      context: context,
      builder: (ctx) {
        return Obx(() => MultiSelectBottomSheet(
              title: Center(
                child: Text(
                  'Choisir une langue',
                  style: filtreTitle,
                ),
              ),
              cancelText: const Text("Annuler"),
              items:
                  controller.langues.map((e) => MultiSelectItem(e, e)).toList(),
              initialValue: controller.Selectedlangues.value,
              onConfirm: (values) {
                controller.Selectedlangues.value = values;
              },
              maxChildSize: 0.8,
            ));
      },
    );
    // print(Selectedlangues.length);
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Paramètres".toUpperCase(),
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
              hasScrollBody: false,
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
                  padding: EdgeInsets.symmetric(horizontal: 50.0.w),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 30.h,
                        ),
                        Text(
                          'Langue',
                          style: filtreTitle,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        // MultiSelectDialogField(
                        //   items: langues.map((e) => MultiSelectItem(e, e)).toList(),
                        //   listType: MultiSelectListType.LIST,
                        //   onConfirm: (values) {
                        //     Selectedlangues = values;
                        //   },
                        // ),
                        buildDropdownButton("Choisir une langue", context),
                        SizedBox(
                          height: 20.h,
                        ),
                        // Obx(() => controller.Selectedlangues.isNotEmpty
                        //     ? Tags(
                        //         itemCount: controller.Selectedlangues.length,
                        //         spacing: 3.5.w,
                        //         itemBuilder: (int index) {
                        //           final item =
                        //               controller.Selectedlangues.value[index];
                        //           return ItemTags(
                        //             // Each ItemTags must contain a Key. Keys allow Flutter to
                        //             // uniquely identify widgets.
                        //             key: Key(index.toString()),
                        //             index: index, // required
                        //             elevation: 0,
                        //             active: false,
                        //             color: ThemeColors.langueTagColor,
                        //             borderRadius: BorderRadius.circular(9.r),
                        //             border: Border.all(
                        //               width: 1,
                        //               color: ThemeColors.langueTagColor,
                        //             ),
                        //             pressEnabled: false,
                        //             title: item,
                        //             combine: ItemTagsCombine.withTextBefore,
                        //             textStyle: TextStyle(
                        //                 fontFamily: "Circe",
                        //                 fontWeight: FontWeight.bold,
                        //                 fontSize: 14.sp),
                        //
                        //             removeButton: ItemTagsRemoveButton(
                        //               backgroundColor:
                        //                   ThemeColors.langueTagColor,
                        //               color: Colors.black,
                        //               // icon: ,
                        //               onRemoved: () {
                        //                 controller.Selectedlangues.remove(item);
                        //                 //required
                        //                 return true;
                        //               },
                        //             ), // OR null,
                        //           );
                        //         },
                        //       )
                        //     : Container()),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Autoriser les notifications',
                              style: permissionTextStyle,
                            ),
                            CustomWidget().buildCupertinoSwitch(
                                controller.notifPermission),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Autoriser localisation',
                              style: permissionTextStyle,
                            ),
                            CustomWidget().buildCupertinoSwitch(
                                controller.locationPermission)
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Conditions & termes d’utilsisation',
                              style: permissionUnderlineTextStyle,
                            ),
                            MyCheckbox(key: UniqueKey())
                          ],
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

  buildDropdownButton(text, context) {
    return GestureDetector(
      onTap: () => _showMultiSelect(context),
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

  Widget buildSwitch(String name, RxBool rxBool) {
    return Obx(
      () => Row(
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
            child: FlutterSwitch(
                value: rxBool.value,
                width: 50.w,
                height: 30.h,
                toggleSize: 25.0.sp,
                activeColor: ThemeColors.primaryColor,
                inactiveColor: ThemeColors.switchOffColor,
                onToggle: (val) {
                  rxBool.value = val;
                }),
          ),
        ],
      ),
    );
  }

  buildBottomSheetContainer() {
    List<String> soinVisage = [
      "Nettoyants et toniques",
      "Exfoliant",
      "Masque",
      "Soins des yeux et lèvres",
      "Sérums et traitements",
      "Soins des yeux",
      "Soins des Lèvres ",
      "Soins Solaires ",
      "Soins Bouche"
    ];
    List<String> soinCorps = [
      "Gel Douche",
      "Nettoyants et toniques",
      "Laits de corps",
      "Crèmes déodorantes",
      "Gels Gommants",
      "Bath Bombs",
      "Soins des mains",
      "Soins des pieds"
    ];
    List<String> soinCheveux = [
      "Shampoing",
      "Après-shampoing",
      "Lotion Capillaire",
      "Huile Capillaire"
    ];

    List<String> bebe = [
      "Bain bébé",
      "Hydratation bébé",
      "Soins bouche",
      "Décongestionnant",
      "Nettoyants",
      "Soins pour le change"
    ];
    List<String> hygieneIntime = ["Nettoyant"];
    return DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        builder: (_, controller) => Container(
            decoration: BoxDecoration(
                color: ThemeColors.whiteColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10.r),
                    topRight: Radius.circular(10.r))),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
              child: ListView(
                controller: controller,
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
                  Expanded(
                    child: ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: soinVisage.length,
                        shrinkWrap: true,
                        itemBuilder: ((context, index) => Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: Text(
                                soinVisage[index],
                                style: filterSubTitleUnselected,
                              ),
                            ))),
                  ),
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
                  Expanded(
                    child: ListView.builder(
                        itemCount: soinCorps.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: ((context, index) => Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: Text(
                                soinCorps[index],
                                style: filterSubTitleUnselected,
                              ),
                            ))),
                  ),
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
                  Expanded(
                    child: ListView.builder(
                        itemCount: soinCheveux.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: ((context, index) => Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: Text(
                                soinCheveux[index],
                                style: filterSubTitleUnselected,
                              ),
                            ))),
                  ),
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
                  Expanded(
                    child: ListView.builder(
                        itemCount: bebe.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: ((context, index) => Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: Text(
                                bebe[index],
                                style: filterSubTitleUnselected,
                              ),
                            ))),
                  ),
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
                  Expanded(
                    child: ListView.builder(
                        itemCount: hygieneIntime.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: ((context, index) => Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: Text(
                                hygieneIntime[index],
                                style: filterSubTitleUnselected,
                              ),
                            ))),
                  ),
                ],
              ),
            )));
  }
}
