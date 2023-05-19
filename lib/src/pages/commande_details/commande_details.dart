import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/custom_app_bar.dart';

class CommandeDetailsScreen extends StatelessWidget {
  const CommandeDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "Détails de la commande".toUpperCase(),
              appBarColor: ThemeColors.primaryColor,
              textColor: ThemeColors.whiteColor,
              leadingIcon: 'assets/icons/long_arrow_left.svg',
              trailingIcon: '',
              leadingPressed: () {
                Navigator.pop(context);
              },
              buildAccount: false,
              isPinned: true,
            ),
            //  Container(color: ThemeColors.blackColor),
            // SliverList(delegate: SliverChildBuilderDelegate((context, index) {
            //   return Row(
            //     children: [
            //       Image.asset("assets/images/box_image.png"),
            //     ],
            //   );
            // })),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Container(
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 40.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    CircleAvatar(
                                        radius: 15.r,
                                        child: Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 15.h,
                                        ),
                                        backgroundColor:
                                            ThemeColors.pulseColor),
                                    SizedBox(
                                      height: 140.h,
                                      child: const VerticalDivider(
                                        color: ThemeColors.dividerGreyColor,
                                      ),
                                    )
                                  ],
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 20.0.w),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Commande #3456_REF01',
                                        style: commande,
                                      ),
                                      Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 5.h),
                                        child: Text('Placée le : 20/20/2022',
                                            style: commandeText),
                                      ),
                                      Text('Nombre d’article : 4',
                                          style: commandeText),
                                      Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 5.h),
                                        child: Text('Achat totale : 223 DT',
                                            style: commandeText),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            top: 5.h, bottom: 20.h),
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: ThemeColors.greenColor,
                                              borderRadius:
                                                  BorderRadius.circular(3.r)),
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 20.w),
                                            child: Text(
                                              'Livré',
                                              style: commandeTag,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Text('Articles dans votre commande',
                                          style: commande),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            ListView.builder(
                              itemCount: 5,
                              shrinkWrap: true,
                              // padding: EdgeInsets.symmetric(vertical: 5.h),
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (BuildContext context, int index) {
                                return GestureDetector(
                                  // onTap: () => Get.toNamed("/detailCommande"),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            constraints: BoxConstraints(
                                              minHeight: 80.h,
                                              minWidth: 80.w,
                                              maxHeight: 110.h,
                                              maxWidth: 110.w,
                                            ),
                                            child: Image.asset(
                                                "assets/images/mousse2.jpg",
                                                fit: BoxFit.scaleDown),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                left: 20.w, top: 20.h),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: 180.w,
                                                  child: Text(
                                                    'Lorem Ipsum Mashtosh sqdfqsfqsfqsdqsdq',
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: parrainage,
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 5.h,
                                                ),
                                                Text(
                                                  '#categorie',
                                                  style: parainnage,
                                                ),
                                                SizedBox(
                                                  height: 5.h,
                                                ),
                                                Text(
                                                  '#quantité',
                                                  style: parainnage,
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5.h,
                                      ),
                                      OutlinedButton(
                                        child: Text('Voir le produit',
                                            style: viewProduct),
                                        style: OutlinedButton.styleFrom(
                                            foregroundColor:
                                                ThemeColors.primaryColor,
                                            minimumSize: Size(300.w, 30.h),
                                            backgroundColor: Colors.white,
                                            side: BorderSide(
                                                color: ThemeColors.primaryColor,
                                                width: 1.w),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10.r)))),
                                        onPressed: () {
                                          // ignore: avoid_print
                                          print('Pressed');
                                        },
                                      ),
                                      SizedBox(
                                        height: 5.h,
                                      ),
                                      Divider(
                                        height: 1.h,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            SizedBox(
                              height: 18.h,
                            ),
                            buildInfoItem("Méthode de paiement",
                                "Cash + 7 DT Frais de livraison", false),
                            buildInfoItem("Adresse",
                                "20, rue nawress, Jardin de Carthage ", false),
                            buildDate(),
                            SizedBox(
                              height: 50.h,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildInfoItem(String title, String value, bool last) {
    if (last) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Text(
              title,
              style: infoTitle,
            ),
          ),
          SizedBox(
            height: 5.h,
          ),
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Text(value, style: infoValue),
          ),
          SizedBox(
            height: 18.h,
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: Text(
            title,
            style: infoTitle,
          ),
        ),
        SizedBox(
          height: 5.h,
        ),
        Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: Text(value, style: infoValue),
        ),
        SizedBox(
          height: 18.h,
        ),
        Divider(
          height: 1.h,
        ),
        SizedBox(
          height: 18.h,
        ),
      ],
    );
  }

  buildDate() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: Text(
            "Date et heure de réception",
            style: infoTitle,
          ),
        ),
        SizedBox(
          height: 5.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text(
                    "Date",
                    style: infoTitle,
                  ),
                ),
                SizedBox(
                  height: 5.h,
                ),
                Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: Text("01.03.2022", style: infoValue),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(right: 80.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10.w),
                    child: Text(
                      "Heure",
                      style: infoTitle,
                    ),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 10.w),
                    child: Text("15:00", style: infoValue),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
