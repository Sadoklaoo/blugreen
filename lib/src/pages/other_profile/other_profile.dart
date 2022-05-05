
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bluegreen_app/src/widgets/custom_app_bar.dart';
import 'package:get/get.dart';

class OtherProfileScreen extends StatelessWidget {
  const OtherProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Ajouter un profile".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              trailingIcon: '',
              leadingPressed: () {
                Navigator.pop(context);
              },
              trailingPressed: () {
                //   Navigator.pop(context);
              },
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
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 50.h,
                      ),
                      Text('Information personnelles',
                          style: TextStyle(
                              color: ThemeColors.textColor,
                              fontSize: 20.sp,
                              fontFamily: "Poppins",
                              fontWeight: FontWeight.w400)),
                      SizedBox(
                        height: 10.h,
                      ),
                      Padding(
                        padding:  EdgeInsets.symmetric(horizontal: 30.w),
                        child: SizedBox(
                          height: 57.h,
                          child: Text(
                            'Les recommandations pour votre ami(e), proche Vous seront révélés en quelques coups de pouce',
                            style: TextStyle(
                                color: ThemeColors.textColor,
                                fontSize: 14.sp,
                                fontFamily: "Source Serif Pro",
                                fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            labelText: "Pseudo",
                          ),
                          keyboardType: TextInputType.text,
                          obscureText: false,
                        ),
                      ),
                      SizedBox(
                        height: 19.h,
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 30.0.w, right: 30.0.w),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            labelText: "Email",
                          ),
                          keyboardType: TextInputType.emailAddress,
                          obscureText: false,
                        ),
                      ),

                      SizedBox(
                        height: height/2.5,
                      ),
                      Center(
                        child: ConstrainedBox(
                          constraints:
                          BoxConstraints.tightFor(width: 240.w, height: 44.h),
                          child: ElevatedButton(
                            onPressed: () {
                              Get.toNamed("/startQ&A");
                            },
                            child: Text(
                              'Suivant',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                color: ThemeColors.text2Color,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              primary: ThemeColors.primaryAccentColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildExpansionTile(int id, String question, String response) {
    return ExpansionTile(
      key: PageStorageKey(id),
      title: Text(
        question,
        style: faqTitleTextStyle,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
      ),
      iconColor: ThemeColors.faqColor,
      collapsedIconColor: ThemeColors.faqColor,
      initiallyExpanded: false,
      controlAffinity: ListTileControlAffinity.trailing,
      //expandedAlignment: Alignment.centerLeft,
      childrenPadding: EdgeInsets.only(top: 5.h, left: 10.w, bottom: 20.h),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      tilePadding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
      children: [
        Text(
          question,
          softWrap: true,
          style: faqTitleOpenedTextStyle,
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 5.0.h),
          child: Text(response,style: faqDescriptionOpenedTextStyle),
        )
      ],
    );
  }
}
