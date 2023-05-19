import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bluegreen/src/widgets/custom_app_bar.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    final List<Map<String, dynamic>> _items = List.generate(
        50,
        (index) => {
              "id": index,
              "question":
                  "This is a generated quetion number $index to see response you have to expand it?",
              "reponse":
                  "This is the main content of item $index. It is very long and you have to expand the tile to see it. consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "
            });
    return Scaffold(
      ///Bottom APP
      // bottomNavigationBar: FABBottomAppBar(
      //   color: ThemeColors.bottomInactiveColor,
      //   selectedColor: ThemeColors.primaryColor,
      //   notchedShape: const CircularNotchedRectangle(),
      //   //onTabSelected: controller.changeRootPageIndex,
      //   items: [
      //     FABBottomAppBarItem(iconData: "assets/icons/home.svg"),
      //     FABBottomAppBarItem(iconData: "assets/icons/gift.svg"),
      //     FABBottomAppBarItem(iconData: "assets/icons/bell_ring_icon.svg"),
      //     FABBottomAppBarItem(
      //         iconData: "assets/icons/shopping_bag_icon.svg", count: 9),
      //   ],
      //   backgroundColor: ThemeColors.primaryThirdColor,
      //   onTabSelected: (int value) {},
      // ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {},
      //   child: SvgPicture.asset("assets/icons/butterfly_icon.svg"),
      //   elevation: 2.0,
      // ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      backgroundColor: ThemeColors.primaryColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppBar(
              title: "FAQ".toUpperCase(),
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
                      padding:
                          EdgeInsets.only(left: 30.0.w, right: 30.w, top: 20.h),
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemCount: _items.length,
                      itemBuilder: (BuildContext context, int index) {
                        final item = _items[index];
                        return buildExpansionTile(
                            item['id'], item['question'], item['reponse']);
                      }),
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
          child: Text(response, style: faqDescriptionOpenedTextStyle),
        )
      ],
    );
  }
}
