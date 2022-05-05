import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:flutter/material.dart';

class MyCheckbox extends StatefulWidget {
  const MyCheckbox({required Key key}) : super(key: key);

  @override
  _MyCheckboxState createState() => _MyCheckboxState();
}

class _MyCheckboxState extends State<MyCheckbox> {
  bool value = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(

        ///CHECKBOX
        onTap: () {
          setState(() {
            value = !value;
          });
        },
        child: Container(
          decoration:
              const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
          child: value
              ? Container(
                  padding: const EdgeInsets.all(5.0),
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: ThemeColors.pulseColor),
                  child: const Icon(
                    Icons.check,
                    size: 20.0,
                    color: Colors.white,
                  ))
              : Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                      color: ThemeColors.searchborderGreyColor,
                  ),
                  padding: const EdgeInsets.all(5.0),
                  child: const Icon(
                    Icons.check,
                    size: 20.0,
                    color: Colors.white,                ),
                ),
        ));
  }
}
