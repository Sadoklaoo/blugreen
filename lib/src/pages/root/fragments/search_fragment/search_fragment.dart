import 'package:bluegreen_app/src/pages/product_details/product_details_controller.dart';
import 'package:bluegreen_app/src/utils/app_design.dart';
import 'package:bluegreen_app/src/utils/app_theme_colors.dart';
import 'package:bluegreen_app/src/widgets/product_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({
    Key? key,
    // required this.product,
    required this.categorieName,
  }) : super(key: key);
  final controller = Get.find<ProductDetailsController>();
  final String categorieName;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [SliverToBoxAdapter(child: buildSearchScreen(context))],
    );
  }

  Widget buildSearchScreen(context) {
    return SingleChildScrollView(
      child: Container(
        width: MediaQuery.of(context).size.width,
        color: ThemeColors.primaryColor,
        child: Container(
          decoration: const BoxDecoration(
              color: ThemeColors.whiteColor,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              boxShadow: [
                BoxShadow(
                    color: ThemeColors.blackColor,
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(0, 5))
              ]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20.h,
              ),
              buildSearchBar(),
              SizedBox(
                height: 10.h,
              ),
              buildProducts()
            ],
          ),
        ),
      ),
    );
  }

  buildSearchBar() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(
                  width: 1.0, color: ThemeColors.searchborderGreyColor),
              borderRadius: BorderRadius.circular(10.r)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(children: [
              Expanded(
                child: TextField(
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Recherchez un produit',
                        hintStyle: editTextHint)),
              ),
              GestureDetector(
                onTap: (() => Get.toNamed("/filtre")),
                child: SvgPicture.asset(
                  "assets/icons/filter_icon.svg",
                  color: ThemeColors.bottomInactiveColor,
                ),
              ),
            ]),
          ),
        ));
  }

  Widget buildProducts() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "Produits",
                style: titleTextStyle,
              ),
            ],
          ),
          GridView.builder(
              //padding: EdgeInsets.all(0),
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              physics: const ScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  childAspectRatio: 2 / 3,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5),
              itemCount: 40,
              itemBuilder: (BuildContext ctx, index) {
                // return controller.prods[index];
                return ProductListItem(
                    isDiscounted: true,
                    discountPercentage: 10,
                    allergiesSetted: false,
                    title: "title $index",
                    price: index.toDouble(),
                    ingredientsCounts: const [1, 2, 3],
                    isWhite: false,
                    thumbColor: ThemeColors.blackColor);
              })
        ],
      ),
    );
  }
}
