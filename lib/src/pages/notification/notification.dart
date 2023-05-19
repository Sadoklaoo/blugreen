import 'dart:math';

import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lorem/flutter_lorem.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    Random random = Random();
    final List<String> icons = [
      "home.svg",
      "gift.svg",
      "shopping_bag_icon.svg",
      "bell_ring_icon.svg",
      "butterfly_icon.svg"
    ];
    final List<Map<String, dynamic>> _items = List.generate(50, (index) {
      int randomNumber = random.nextInt(60) + 10;
      int randomIcon = random.nextInt(5);
      bool randomBool = random.nextBool();
      return {
        "id": index,
        "title": lorem(paragraphs: 1, words: randomNumber),
        "icon": icons[randomIcon],
        "isSpecial": randomBool,
      };
    });
    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      body: CustomScrollView(
        slivers: [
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
              child: SingleChildScrollView(
                child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    itemCount: _items.length,
                    itemBuilder: (BuildContext context, int index) {
                      final item = _items[index];
                      return buildNotification(item['id'], item['title'],
                          item['icon'], item['isSpecial']);
                    }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  buildNotification(int id, String title, String icon, bool special) {
    Color color = special ? ThemeColors.primaryColor : ThemeColors.notifColor;
    Color iconColor =
        special ? ThemeColors.primaryAccentColor : ThemeColors.faqColor;

    return ListTile(
      minVerticalPadding: 10.w,
      leading: Container(
        width: 60.w,
        height: 60.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
              child: SvgPicture.asset(
            "assets/icons/$icon",
            color: iconColor,
          )),
        ),
      ),
      title: Text(
        title,
        style: faqTitleTextStyle,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
