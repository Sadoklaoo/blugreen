import 'package:bluegreen/src/pages/card_info/card_info_controller.dart';
import 'package:bluegreen/src/utils/app_design.dart';
import 'package:bluegreen/src/utils/app_strings.dart';
import 'package:bluegreen/src/utils/app_theme_colors.dart';
import 'package:bluegreen/src/utils/app_utils.dart';
import 'package:bluegreen/src/utils/card_number_input_formatter.dart';
import 'package:bluegreen/src/utils/card_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bluegreen/src/widgets/custom_app_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class CardInfoScreen extends StatelessWidget {
  CardInfoScreen({Key? key}) : super(key: key);
  OutlineInputBorder? border;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final controller = Get.find<CardInfoController>();
  late String dropdownmonthValue = '1';
  late String dropdownyearValue = '2022';
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ThemeColors.primaryColor,
      resizeToAvoidBottomInset: true,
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
              hasScrollBody: true,
              child: SingleChildScrollView(
                //   padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    buildBankCard("visa.svg", width),
                    //  buildBankCard("master_card.svg"),
                    SizedBox(
                      height: height / 60,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: ThemeColors.whiteColor,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.r),
                            topRight: Radius.circular(20.r)),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30.0.w),
                        child: Form(
                          key: controller.formKey,
                          autovalidateMode: controller.autoValidateMode,
                          child: Column(
                            children: [
                              SizedBox(
                                height: 30.h,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: width / 2,
                                    height: 85.h,
                                    child: TextFormField(
                                      keyboardType: TextInputType.number,
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      decoration: const InputDecoration(
                                        border: UnderlineInputBorder(),
                                        filled: true,
                                        labelText: "Numéro de la carte ",
                                        hintText: 'XXXX XXXX XXXX XXXX',
                                      ),
                                      obscureText: false,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(16),
                                        CardNumberInputFormatter()
                                      ],
                                      onChanged: (value) {
                                        controller.cardNumber.value = value;
                                      },
                                      onSaved: (value) {
                                        controller.paymentCard.number =
                                            CardUtils.getCleanedNumber(value!);
                                      },
                                      validator: CardUtils.validateCardNum,
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 3.5,
                                    height: 85.h,
                                    child: TextFormField(
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        border: UnderlineInputBorder(),
                                        filled: true,
                                        labelText: "CVV ",
                                        hintText: 'XXX',
                                      ),
                                      obscureText: false,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(3),
                                      ],
                                      onSaved: (value) {
                                        controller.paymentCard.cvv =
                                            int.parse(value!);
                                      },
                                      validator: CardUtils.validateCVV,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              SizedBox(
                                width: width,
                                height: 85.h,
                                child: TextFormField(
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: const InputDecoration(
                                    border: UnderlineInputBorder(),
                                    filled: true,
                                    labelText: "Email ",
                                    hintText: 'Jane.doe@gmail.com',
                                  ),
                                  obscureText: false,
                                  onSaved: (value) {
                                    controller.paymentCard.email = value!;
                                  },
                                  validator: (input) => input!.isValidEmail()
                                      ? null
                                      : "Verifier votre email",
                                ),
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              SizedBox(
                                width: width,
                                height: 85.h,
                                child: TextFormField(
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  keyboardType: TextInputType.name,
                                  decoration: const InputDecoration(
                                    border: UnderlineInputBorder(),
                                    filled: true,
                                    labelText: "Titulaire de la carte ",
                                    hintText: 'Jane Doe',
                                  ),
                                  obscureText: false,
                                  onChanged: (value) {
                                    controller.paymentCard.name = value;
                                    controller.cardHolderName.value = value;
                                  },
                                  onSaved: (value) {},
                                  validator: (String? value) => value!.isEmpty
                                      ? AppStrings.fieldReq
                                      : null,
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  buildDropdown(
                                    'Mois',
                                    width,
                                    controller.Allmonths,
                                    controller.dropdownMonthValue,
                                    controller.paymentCard.month,
                                  ),
                                  buildDropdown(
                                    'Année',
                                    width,
                                    // controller.getYearsList(),
                                    controller.allYears,
                                    controller.dropdownYearValue,
                                    controller.paymentCard.year,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 30.h,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                child: Center(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints.tightFor(
                                        width: 240.w, height: 44.h),
                                    child: ElevatedButton(
                                      onPressed: () {
                                        controller.validateInputs(context);
                                        // Get.to(() => const OrderPendingScreen(
                                        //     isPaid: true, isShippment: true));
                                      },
                                      child: Text(
                                        "Confirmer",
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontFamily: 'Source Serif Pro',
                                          fontWeight: FontWeight.w700,
                                          color: ThemeColors.whiteColor,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            ThemeColors.primaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildDropdown(String? label, double? width, List<String> list,
      dynamic dropdownVal, int? cardMonth) {
    return SizedBox(
      width: (width! / 2.8),
      child: Obx(() => DropdownButtonFormField(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              labelText: label,
              border: const UnderlineInputBorder(),
            ),
            value: dropdownVal.value.toString(),
            items: list
                .map((value) => DropdownMenuItem(
                      value: value,
                      child: Text(
                        value,
                      ),
                    ))
                .toList(),
            icon: Padding(
              padding: EdgeInsets.only(left: 24.5.w),
              child: SvgPicture.asset(
                "assets/icons/dropdown_icon.svg",
                color: ThemeColors.blackColor,
              ),
            ),
            onChanged: (Object? value) {
              dropdownVal.value = value!.toString();
              cardMonth = int.tryParse(value.toString())!;
            },
          )),
    );
  }

  buildBankCard(icon, width) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: 315.w,
            maxWidth: 315.w,
          ),
          child: Material(
            color: ThemeColors.whiteColor.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10.r),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(
                        AppStrings.app_assets_icons + "puce.svg",
                      ),
                      Obx(
                        () => Text(
                          controller.dropdownMonthValue.value +
                              '/' +
                              controller.dropdownYearValue.value,
                          style: cardExpDate,
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: Obx(() => Text(
                          controller.cardNumber.value,
                          style: cardNumber,
                        )),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Titulaire de la carte',
                            style: textCard,
                          ),
                          Obx(
                            () => SizedBox(
                              width: width / 2,
                              child: Text(
                                controller.cardHolderName.value,
                                style: cardNumber,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                        ],
                      ),
                      SvgPicture.asset(AppStrings.app_assets_icons + icon)
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
