import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bluegreen_app/src/widgets/custom_app_bar.dart';

class PaymentOptionsScreen extends StatelessWidget {
  const PaymentOptionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
                      height: 50.h,
                    ),
                    buildCard(true, "Carte bancaire",
                        "Vous serez redirigé vers l’interface de paiement sécurisée de notre partenaire."),
                    buildCard(true, "À la livraison",
                        "PS: un montant minimum est requis."),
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
          child: SizedBox(
            width: 700.w,
            height: 110.h,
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
