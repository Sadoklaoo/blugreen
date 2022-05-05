import 'package:bluegreen_app/src/widgets/custom_popup_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final Color appBarColor;
  final Color textColor;
  final String? leadingIcon;
  final String? trailingIcon;
  final VoidCallback? leadingPressed;
  final VoidCallback? trailingPressed;
  final bool? buildAccount;
  final bool isPinned;

  const CustomAppBar(
      {Key? key,
      required this.title,
      required this.appBarColor,
      required this.textColor,
      this.leadingIcon,
      this.trailingIcon,
      this.leadingPressed,
      this.trailingPressed,
      this.buildAccount,
      required this.isPinned})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: appBarColor,
      pinned: isPinned,
      floating: true,
      snap: true,
      leading: buildLeading(),
      centerTitle: true,
      title: Text(
        title,
        style: TextStyle(
            color: textColor,
            fontSize: 13.sp,
            fontFamily: "Source Serif Pro",
            letterSpacing: 1.6,
            fontWeight: FontWeight.w600),
      ),
      actions: [buildTrailing()],
    );
  }

  Widget buildTrailing() {
    if (trailingIcon != '') {
      return Padding(
        padding: EdgeInsets.only(right: 20.0.w),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: trailingPressed!,
            child: Container(
              margin: EdgeInsets.all(4.h),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                trailingIcon!,
                fit: BoxFit.scaleDown,
                color: textColor,
              ),
            ),
          ),
        ),
      );
    } else {
      if (buildAccount!) {
        return const CustomPopupMenu();
      }
      return Container();
    }
  }

  Widget buildLeading() {
    if (leadingIcon!.isNotEmpty) {
      return Padding(
        padding: EdgeInsets.only(left: 20.0.w),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: leadingPressed!,
            child: Container(
              margin: EdgeInsets.all(4.h),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                leadingIcon!,
                fit: BoxFit.scaleDown,
                color: textColor,
              ),
            ),
          ),
        ),
      );
    } else {
      return Container();
    }
  }
}
