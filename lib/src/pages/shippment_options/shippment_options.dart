import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bluegreen_app/src/widgets/custom_app_bar.dart';

class ShippmentOptionsScreen extends StatelessWidget {
  const ShippmentOptionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Mode de livraison".toUpperCase(),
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
                      height: 50.h,
                    ),
                    buildCard(true, "Livraison à domicile",
                        "Vous serez redirigé vers l’interface de paiement sécurisée de notre partenaire."),
                    buildCard(true, "Point relais ( Réserver et collecter )",
                        "Vous serez redirigé vers l’interface du choix des points relais."),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildCard(available, title, desc) {
    if (available) {
      return Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(15.r),
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  title,
                  style: shippmentChoiceTitleEnable,
                ),
                Text(
                  desc,
                  style: shippmentChoiceDescEnable,
                )
              ],
            ),
          ),
        ),
      );
    } else {
      return Card(
        elevation: 3,
        color: Colors.white.withOpacity(0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                title,
                style: shippmentChoiceTitleDisable,
              ),
              Text(
                desc,
                style: shippmentChoiceDescDisable,
              )
            ],
          ),
        ),
      );
    }
  }
}
