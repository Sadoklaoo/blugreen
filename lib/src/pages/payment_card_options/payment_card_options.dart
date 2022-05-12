import 'package:bluegreen_app/src/pages/card_info/card_info.dart';
import 'package:bluegreen_app/src/pages/card_info/card_info_binding.dart';
import 'package:bluegreen_app/src/pages/card_info/card_info_controller.dart';
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_strings.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bluegreen_app/src/widgets/custom_app_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class PaymentCardOptionsScreen extends StatelessWidget {
  const PaymentCardOptionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Mode de payement".toUpperCase(),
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
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    Card(
                      elevation: 3,
                      color: ThemeColors.greyBankColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: SizedBox(
                        width: 700.w,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.w, vertical: 30.h),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Carte bancaire",
                                      style: cardTitle,
                                    ),
                                    Text(
                                      "Vous serez redirigé vers l’interface de paiement sécurisée de notre partenaire.",
                                      style: cardDesc,
                                    )
                                  ],
                                )),
                            buildButton("visa.svg"),
                            buildButton("mastercard.svg"),
                            Padding(
                              padding: EdgeInsets.only(top: 20.h),
                              child: Container(
                                decoration: BoxDecoration(
                                    color: ThemeColors.whiteColor,
                                    borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(10.r),
                                        bottomRight: Radius.circular(10.r))),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20.w,
                                    vertical: 10.h,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Total :',
                                          style: cartTotalTitleBlack),
                                      Text(
                                        '55.00 DT',
                                        style: cartTotalTitleBlack,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height / 20,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildButton(icon) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: 500.w,
          minHeight: 45.h,
          maxWidth: 500.w,
          maxHeight: 45.h,
        ),
        child: Material(
          color: ThemeColors.whiteGreyColor,
          borderRadius: BorderRadius.circular(5.r),
          child: InkWell(
            onTap: () {
              Get.lazyPut(() => CardInfoController());
              Get.to(CardInfoScreen(),
                  arguments: icon, binding: CardInfoBinding());
            },
            borderRadius: BorderRadius.circular(5.r),
            child: Center(
                child: SvgPicture.asset(
              AppStrings.app_assets_icons + icon,
            )),
          ),
        ),
      ),
    );
  }
}
