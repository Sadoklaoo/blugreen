import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_theme_colors.dart';

const kHintTextStyle = TextStyle(
  color: Colors.white,
  fontFamily: 'OpenSans',
);

const kLabelStyle = TextStyle(
  color: ThemeColors.greyColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Lato',
);

final kBoxDecorationStyle = BoxDecoration(
  color: ThemeColors.primaryColor,
  borderRadius: BorderRadius.circular(20.0),
  boxShadow: const [
    BoxShadow(
      color: Colors.black12,
      blurRadius: 6.0,
      offset: Offset(0, 2),
    ),
  ],
);

/// Home Screen Tabs text style
var homeTabTextStyle = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.w500,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);

/// general title text style
var titleTextStyle = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 18.sp,
);

/// general title text style
var introDescription = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 18.sp,
  letterSpacing: -0.5,
);

/// Box List title text style
var boxListTitleTextStyle = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'DMSerifDisplay',
  fontSize: 20.sp,
);

var cardNumber = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'DMSerifDisplay',
  fontSize: 24.sp,
);

/// Home Screen Tabs text style
var callToActionTextStyle = TextStyle(
  color: ThemeColors.thirdColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Source Serif Pro',
  letterSpacing: -0.5,
  fontSize: 14.sp,
);

var remiseTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif Pro',
  letterSpacing: -0.5,
  fontSize: 12.sp,
);
var textCard = TextStyle(
  color: ThemeColors.whiteColor.withOpacity(0.3),
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif Pro',
  fontSize: 12.sp,
);

var labelStyle = TextStyle(
  color: ThemeColors.textColor.withOpacity(0.5),
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 12.sp,
);

var faqTitleTextStyle = TextStyle(
  color: ThemeColors.faqColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 16.sp,
);
var faqTitleOpenedTextStyle = TextStyle(
  color: ThemeColors.text2Color,
  fontWeight: FontWeight.w600,
  fontFamily: 'Source Serif Pro',
  letterSpacing: -0.5,
  fontSize: 14.sp,
);

var faqDescriptionOpenedTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 12.sp,
);

var profileInfoTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'DMSerifDisplay',
  letterSpacing: -0.5,
  fontSize: 44.sp,
);

var profileInfoDescTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 16.sp,
);

/// Drawer text style
var drawerTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif Pro',
  letterSpacing: -0.5,
  fontSize: 16.sp,
);

var confirmationHintTextStyle = TextStyle(
  color: ThemeColors.textColor.withOpacity(0.5),
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif Pro',
  letterSpacing: -0.5,
  fontSize: 11.sp,
);

var confirmationHint2TextStyle = TextStyle(
  color: ThemeColors.textColor.withOpacity(0.5),
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 11.sp,
);
var confirmationTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Source Serif Pro',
  letterSpacing: -0.5,
  fontSize: 15.sp,
);

/// Marque text style
var marqueHomeTextStyle = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif Pro',
  letterSpacing: -0.5,
  fontSize: 14.sp,
);

/// Marque Product Count text style
var productsCountHomeTextStyle = TextStyle(
  color: ThemeColors.marqueProdCountColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif Pro',
  letterSpacing: -0.5,
  fontSize: 14.sp,
);

/// product item title text style
var itemTitleTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 12.sp,
);

var itemTitleWhiteTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 12.sp,
);

/// add to cart text style
var actionButtonTitleTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 11.sp,
);
// add to cart text style
var actionButtonTitleTextStyleWhite = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 11.sp,
);

/// add to cart unavailable text style
var actionButtonTitleUnavailableTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 11.sp,
);

/// add to cart discount text style
var actionButtonDiscountTitleTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 11.sp,
);

/// box title text style
var boxTitleTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.w400,
  fontFamily: 'DMSerifDisplay',
  letterSpacing: -0.5,
  fontSize: 20.sp,
);

/// item price text style
var itemPriceTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.w500,
  fontFamily: 'Poppins',
  fontSize: 18.sp,
);

var itemPriceWhiteTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.w500,
  fontFamily: 'Poppins',
  fontSize: 18.sp,
);

///box price  text style
var boxPriceTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.w500,
  letterSpacing: -0.5,
  fontFamily: 'DMSerifDisplay',
  fontSize: 24.sp,
);

///  Ingredient count text style
var itemIngredientCountTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.w500,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 10.sp,
);

///  banner text style
var redBannerTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.w700,
  fontFamily: 'Source Serif Pro',
  letterSpacing: -0.5,
  fontSize: 14.sp,
);

///  banner text style
var redBannerSoftTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.w300,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 12.sp,
);

///  Ingredient text style
var ingredientTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 12.sp,
);

///  Product details Title text style
var detailTitleTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 30.sp,
);

///  Product details Title text style
var detailQuantityTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 13.sp,
);

///  Product details desc text style
var detailDescTextStyle = TextStyle(
  color: ThemeColors.customGreyColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  letterSpacing: -0.5,
  fontSize: 14.sp,
);

///  Product details price text style
var detailPriceTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  fontSize: 20.sp,
);

var discountedDetailPriceTextStyle = TextStyle(
  color: ThemeColors.remiseColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  fontSize: 20.sp,
);

var priceTextStyle = TextStyle(
  color: ThemeColors.customGreyColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  fontSize: 20.sp,
);

///  Product details old price text style
var detailOldPriceTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  decoration: TextDecoration.lineThrough,
  fontSize: 14.sp,
);

///  switch account title text style
var switchAccountTitleTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 18.sp,
);

///  switch account Action title text style
var switchAccountActionTitleTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.w500,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

///  app terms text style
var appTermsTitleTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);

///  switch account active text style
var switchAccountStateTextStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 8.sp,
);

///  switch account skintype text style
var switchAccountSkintypeTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);

/// Ingredient phare description text style
var ingredientPhareDescriptionTs = TextStyle(
  color: ThemeColors.customGreyColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif Pro',
  fontSize: 12.sp,
);

/// Ingredient phare title text style
var ingredientPhareTitleTs = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

// Profile variables
/// Profile title text style
var profileNameTs = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'DMSerifDisplay',
  fontSize: 20.sp,
);

var profileEmailTs = TextStyle(
  color: ThemeColors.greyColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif Pro',
  fontSize: 14.sp,
);

var fidTitle = TextStyle(
  color: ThemeColors.text2Color,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var fidPoints = TextStyle(
  color: ThemeColors.fidPointColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);
var fidText = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);
var stepperSelected = TextStyle(
  color: ThemeColors.text2Color,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);
var stepperUnselected = TextStyle(
  color: ThemeColors.text2Color,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);
var stepperPoints = TextStyle(
  color: ThemeColors.text2Color,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 10.sp,
);
var parainnage = TextStyle(
  color: ThemeColors.customGreyColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);
var parrainage = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

/// General Info text style
var infoValue = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif pro',
  fontSize: 16.sp,
);

var infoTitle = TextStyle(
  color: ThemeColors.titleGreyColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif pro',
  fontSize: 12.sp,
);

var infoEditButtonTitle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

/// Commande
var commandeTag = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 11.sp,
);
var commandeDate = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 11.sp,
);

var commande = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var commandeText = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var text = TextStyle(
  color: ThemeColors.textWithOpColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var textSM = TextStyle(
  color: ThemeColors.textWithOpColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);
var viewProduct = TextStyle(
  color: ThemeColors.primaryColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Source Serif pro',
  fontSize: 12.sp,
);

var viewProductWhite = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Source Serif pro',
  fontSize: 12.sp,
);
var viewProductGrey = TextStyle(
  color: ThemeColors.outlineborderGreyColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Source Serif pro',
  fontSize: 12.sp,
);
var giftAction = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Source Serif pro',
  fontSize: 14.sp,
);

var editTextHint = TextStyle(
  color: ThemeColors.hintGreyColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);

/// Filtre
var filtreTitle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 16.sp,
);

/// Filtre
var permissionTextStyle = TextStyle(
  color: ThemeColors.notifiColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var permissionUnderlineTextStyle = TextStyle(
  color: ThemeColors.notifiColor,
  decoration: TextDecoration.underline,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var chipSelected = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif pro',
  fontSize: 14.sp,
);

var cardExpDate = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif pro',
  fontSize: 12.sp,
);
var chipUnselected = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Source Serif pro',
  fontSize: 14.sp,
);

var locationSelectedTS = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'Source Serif pro',
  fontSize: 13.sp,
);

var filterTitle = TextStyle(
  color: ThemeColors.primaryColor,
  fontWeight: FontWeight.w500,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);
var filterSubTitleUnselected = TextStyle(
  color: ThemeColors.filterGreyColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);
var filterSubTitleSelected = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var subTextStyle = TextStyle(
  color: ThemeColors.textWithOpColor,
  fontWeight: FontWeight.w500,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);

var bluDescTextStyle = TextStyle(
  color: ThemeColors.text2Color,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);

var greenDescTextStyle = TextStyle(
  color: ThemeColors.primaryColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);

var greenTextStyle = TextStyle(
  color: ThemeColors.primaryColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var greenStyle = TextStyle(
  color: ThemeColors.primaryColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var bluegreener = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 14.sp,
);

var bluegreenerDescTextStyle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);

var bannerDesc = TextStyle(
  color: ThemeColors.text2Color,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 12.sp,
);

var cartTitle = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 22.sp,
);

var cartCardTitle = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Poppins',
  fontSize: 17.sp,
);

var cartTotalTitle = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.w600,
  fontFamily: 'SFProDisplay',
  fontSize: 16.sp,
);

var cartTotalTitleWhite = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Circe',
  fontSize: 20.sp,
);

var cartTotalTitleBlack = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Circe',
  fontSize: 20.sp,
);

var cardTitle = TextStyle(
  color: ThemeColors.textColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Circe',
  fontSize: 18.sp,
);

var cardDesc = TextStyle(
  color: ThemeColors.greyCardColor,
  fontWeight: FontWeight.bold,
  fontFamily: 'Circe',
  fontSize: 14.sp,
);

// Choix Livraison

var shippmentChoiceTitleEnable = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Circe',
  fontSize: 18.sp,
);

var shippmentChoiceTitleDisable = TextStyle(
  color: ThemeColors.blackColor.withOpacity(0.51),
  fontWeight: FontWeight.normal,
  fontFamily: 'Circe',
  fontSize: 18.sp,
);

var shippmentChoiceDescEnable = TextStyle(
  color: ThemeColors.blackColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Circe',
  fontSize: 12.sp,
);

var shippmentChoiceDescDisable = TextStyle(
  color: ThemeColors.blackColor.withOpacity(0.51),
  fontWeight: FontWeight.normal,
  fontFamily: 'Circe',
  fontSize: 12.sp,
);

var typeDepeauStyle = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 10.sp,
);

var preoccupations = TextStyle(
  color: ThemeColors.blueColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 10.sp,
);

var distanceConfirmationTS = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.w300,
  fontFamily: 'Poppins',
  fontSize: 11.sp,
);

var selectedLabel = TextStyle(
  color: ThemeColors.whiteColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 16.sp,
);

var unselectedLabel = TextStyle(
  color: ThemeColors.unselectedLabelColor,
  fontWeight: FontWeight.normal,
  fontFamily: 'Poppins',
  fontSize: 16.sp,
);
