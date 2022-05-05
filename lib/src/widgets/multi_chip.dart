import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MultiSelectChip extends StatefulWidget {
  final List<String> reportList;
  const MultiSelectChip(this.reportList, {Key? key}) : super(key: key);
  @override
  _MultiSelectChipState createState() => _MultiSelectChipState();
}

class _MultiSelectChipState extends State<MultiSelectChip> {
  List<String> selectedChoices = [];

  _buildChoiceList() {
    List<Widget> choices = [];
    for (var item in widget.reportList) {
      choices.add(Container(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: ChoiceChip(
          labelPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
          label: Text(item),
          labelStyle:
              selectedChoices.contains(item) ? chipSelected : chipUnselected,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r)),
          selectedColor: ThemeColors.primaryColor,
          selected: selectedChoices.contains(item),
          onSelected: (selected) {
            setState(() {
              selectedChoices.contains(item)
                  ? selectedChoices.remove(item)
                  : selectedChoices.add(item);
            });
          },
        ),
      ));
    }
    return choices;
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: _buildChoiceList(),
    );
  }
}
