import 'package:bluegreen/src/pages/Q&A/age/age.dart';
import 'package:bluegreen/src/pages/Q&A/age/age_binding.dart';
import 'package:bluegreen/src/pages/Q&A/besoin/besoin.dart';
import 'package:bluegreen/src/pages/Q&A/besoin/besoin_binding.dart';
import 'package:bluegreen/src/pages/Q&A/blue_green/blue_green.dart';
import 'package:bluegreen/src/pages/Q&A/blue_green/blue_green_binding.dart';
import 'package:bluegreen/src/pages/Q&A/diagnosis_result/diagnosis_result.dart';
import 'package:bluegreen/src/pages/Q&A/diagnosis_result/diagnosis_result_binding.dart';
import 'package:bluegreen/src/pages/Q&A/gender/gender.dart';
import 'package:bluegreen/src/pages/Q&A/gender/gender_binding.dart';
import 'package:bluegreen/src/pages/Q&A/select_allergy/select_allergy.dart';
import 'package:bluegreen/src/pages/Q&A/select_allergy/select_allergy_binding.dart';
import 'package:bluegreen/src/pages/Q&A/smell/smell.dart';
import 'package:bluegreen/src/pages/Q&A/smell/smell_binding.dart';
import 'package:bluegreen/src/pages/Q&A/spec_allergy/spec_allergy.dart';
import 'package:bluegreen/src/pages/Q&A/spec_allergy/spec_allergy_binding.dart';
import 'package:bluegreen/src/pages/Q&A/start/qna_start.dart';
import 'package:bluegreen/src/pages/Q&A/visage/visage.dart';
import 'package:bluegreen/src/pages/Q&A/visage/visage_binding.dart';
import 'package:bluegreen/src/pages/commande/commande.dart';
import 'package:bluegreen/src/pages/commande_details/commande_details.dart';
import 'package:bluegreen/src/pages/drawer/drawer.dart';
import 'package:bluegreen/src/pages/faq/faq.dart';
import 'package:bluegreen/src/pages/faq/faq_binding.dart';
import 'package:bluegreen/src/pages/favoris/favoris.dart';
import 'package:bluegreen/src/pages/favoris/favoris_binding.dart';
import 'package:bluegreen/src/pages/fidelity/fidelity.dart';
import 'package:bluegreen/src/pages/fidelity/fidelity_binding.dart';
import 'package:bluegreen/src/pages/intro/intro.dart';
import 'package:bluegreen/src/pages/intro/intro_binding.dart';
import 'package:bluegreen/src/pages/login/login.dart';
import 'package:bluegreen/src/pages/notification/notification_binding.dart';
import 'package:bluegreen/src/pages/order_confirmation/order_confirmation.dart';
import 'package:bluegreen/src/pages/order_confirmation/order_confirmation_binding.dart';
import 'package:bluegreen/src/pages/other_profile/other_profile.dart';
import 'package:bluegreen/src/pages/other_profile/other_profile_binding.dart';
import 'package:bluegreen/src/pages/other_profile/other_profile_info/other_profile_info.dart';
import 'package:bluegreen/src/pages/other_profile/other_profile_info/other_profile_info_binding.dart';
import 'package:bluegreen/src/pages/otp/otp.dart';
import 'package:bluegreen/src/pages/otp/otp_binding.dart';
import 'package:bluegreen/src/pages/parrainage/parrainage.dart';
import 'package:bluegreen/src/pages/parrainage/parrainage_binding.dart';
import 'package:bluegreen/src/pages/payment_card_options/payment_card_options.dart';
import 'package:bluegreen/src/pages/payment_card_options/payment_card_options_binding.dart';
import 'package:bluegreen/src/pages/payment_options/payment_options.dart';
import 'package:bluegreen/src/pages/payment_options/payment_options_binding.dart';
import 'package:bluegreen/src/pages/phone_verified/phone_verified.dart';
import 'package:bluegreen/src/pages/recommanded_boxes/recommanded_boxes.dart';
import 'package:bluegreen/src/pages/recommanded_boxes/recommanded_boxes_binding.dart';
import 'package:bluegreen/src/pages/recommanded_products/recommanded_products.dart';
import 'package:bluegreen/src/pages/recommanded_products/recommanded_products_binding.dart';
import 'package:bluegreen/src/pages/root/fragments/cart_fragment/cart_fragment.dart';
import 'package:bluegreen/src/pages/root/fragments/cart_fragment/cart_fragment_binding.dart';
import 'package:bluegreen/src/pages/root/fragments/home_fragment/home_fragment.dart';
import 'package:bluegreen/src/pages/root/fragments/home_fragment/home_fragment_binding.dart';
import 'package:bluegreen/src/pages/root/root.dart';
import 'package:bluegreen/src/pages/root/root_binding.dart';
import 'package:bluegreen/src/pages/selectable_recommanded_products/selectable_recommanded_products.dart';
import 'package:bluegreen/src/pages/selectable_recommanded_products/selectable_recommanded_products_binding.dart';
import 'package:bluegreen/src/pages/setting/settings.dart';
import 'package:bluegreen/src/pages/shippment_options/shippment_options.dart';
import 'package:bluegreen/src/pages/shippment_options/shippment_options_binding.dart';
import 'package:bluegreen/src/pages/signup/signup.dart';
import 'package:bluegreen/src/pages/signup_username/signup_username.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import 'src/blocs/application_bloc.dart';
import 'src/pages/filtre/filtre.dart';
import 'src/pages/filtre/filtre_binding.dart';
import 'src/pages/notification/notification.dart';
import 'src/pages/profile/profile.dart';
import 'src/pages/profiles/profiles.dart';
import 'src/pages/setting/settings_binding.dart';
import 'src/pages/welcome/welcome.dart';
import 'src/utils/app_theme_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    MaterialColor color = const MaterialColor(0xffA87E6F, ThemeColors.color);
    return ChangeNotifierProvider(
      create: (context) => ApplicationBloc(),
      child: ScreenUtilInit(
        builder: (BuildContext context, Widget? child) => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            primarySwatch: color,
          ),
          getPages: [
            GetPage(name: "/welcome", page: () => const WelcomeScreen()),
            GetPage(name: "/myprofile", page: () => const ProfileScreen()),
            GetPage(name: "/mesprofiles", page: () => const ProfilesScreen()),
            GetPage(
                name: "/filtre",
                page: () => FiltreScreen(),
                binding: FiltreBinding()),
            GetPage(
                name: "/intro",
                page: () => IntroScreen(),
                binding: IntroBinding()),
            GetPage(
                name: "/faq",
                page: () => const FaqScreen(),
                binding: FaqBinding()),
            GetPage(
                name: "/settings",
                page: () => SettingsScreen(),
                binding: SettingsBinding()),
            GetPage(
                name: "/favoris",
                page: () => const FavorisScreen(),
                binding: FavorisBinding()),
            GetPage(
                name: "/parrainages",
                page: () => const ParrainageScreen(),
                binding: ParrainageBinding()),
            GetPage(
                name: "/fidelityPoints",
                page: () => const FidelityScreen(),
                binding: FidelityBinding()),
            GetPage(name: "/mescommandes", page: () => const CommandeScreen()),
            GetPage(
                name: "/detailCommande",
                page: () => const CommandeDetailsScreen()),
            GetPage(name: "/login", page: () => const LoginScreen()),
            GetPage(name: "/signup", page: () => const SignUpScreen()),
            GetPage(
                name: "/otp", page: () => OtpScreen(), binding: OtpBinding()),
            GetPage(name: "/verified", page: () => PhoneVerifiedScreen()),
            GetPage(
                name: "/signup_username",
                page: () => const SignUpUsernameScreen()),
            GetPage(
              name: "/startQ&A",
              page: () => const QnAStartScreen(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
              name: "/blue_green",
              page: () => BlueGreenScreen(),
              binding: BlueGreenBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
              name: "/age",
              page: () => AgeScreen(),
              binding: AgeBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
                name: "/gender",
                page: () => GenderScreen(),
                transition: Transition.rightToLeft,
                binding: GenderBinding()),
            GetPage(
              name: "/select_allergy",
              page: () => SelectAllergyScreen(),
              transition: Transition.rightToLeft,
              binding: SelectAllergyBinding(),
            ),
            GetPage(
                name: "/smell",
                page: () => SmellScreen(),
                transition: Transition.rightToLeft,
                binding: SmellBinding()),
            GetPage(
              name: "/spec_allergy",
              page: () => SpecAllergyScreen(),
              binding: SpecAllergyBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
              name: "/besoin",
              page: () => BesoinScreen(),
              binding: BesoinBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
              name: "/visage",
              page: () => VisageScreen(),
              binding: VisageBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
                name: "/shippment_options",
                page: () => const ShippmentOptionsScreen(),
                binding: ShippmentOptionsBinding()),
            GetPage(
              name: "/dashboard",
              page: () => Root(),
              binding: RootBinding(),
            ),
            GetPage(
                name: "/home_fragment",
                page: () => const HomeFragement(),
                binding: HomeFragmentBinding()),
            GetPage(
                name: "/cart_fragment",
                page: () => const CartFragement(),
                binding: CartFragmentBinding()),
            GetPage(
                name: "/notifications",
                page: () => const NotificationScreen(),
                binding: NotificationBinding()),
            GetPage(
                name: "/other_profile",
                page: () => const OtherProfileScreen(),
                binding: OtherProfileBinding()),
            GetPage(
                name: "/other_profile_info",
                page: () => const OtherProfileInfoScreen(),
                binding: OtherProfileInfoBinding()),
            GetPage(
              name: "/drawer",
              page: () => const DrawerScreen(),
            ),
            GetPage(
                name: "/diagnosis_result",
                page: () => DiagnosisResultsScreen(),
                binding: DiagnosisResultBinding()),
            GetPage(
                name: "/payment_options",
                page: () => const PaymentOptionsScreen(),
                binding: PaymentOptionsBinding()),
            GetPage(
                name: "/order_confirmation",
                page: () => OrderConfirmationScreen(),
                binding: OrderConfirmationsBinding()),
            GetPage(
                name: "/payment_card_options",
                page: () => const PaymentCardOptionsScreen(),
                binding: PaymentCardOptionsBinding()),
            GetPage(
                name: "/recommanded_products",
                page: () => RecommandedProductsScreen(),
                binding: RecommandedProductsBinding()),
            GetPage(
                name: "/selectable_recommanded_products",
                page: () => SelectableRecommandedProductsScreen(),
                binding: SelectableRecommandedProductsBinding()),
            GetPage(
                name: "/recommanded_boxes",
                page: () => RecommandedBoxesScreen(),
                binding: RecommandedBoxesBinding()),
            /*GetPage(
              name: "/product_details",
              page: () => ProductDetailsScreen(),
              binding: ProductDetailsBinding(),
            ),*/
          ],
          initialRoute: '/welcome',
        ),
        designSize: const Size(375, 812),
      ),
      /* child: ScreenUtilInit(
        builder: () => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            primarySwatch: color,
          ),
          getPages: <GetPage>[
            GetPage(name: "/welcome", page: () => const WelcomeScreen()),
            GetPage(name: "/myprofile", page: () => const ProfileScreen()),
            GetPage(name: "/mesprofiles", page: () => const ProfilesScreen()),
            GetPage(
                name: "/filtre",
                page: () => FiltreScreen(),
                binding: FiltreBinding()),
            GetPage(
                name: "/intro",
                page: () => IntroScreen(),
                binding: IntroBinding()),
            GetPage(
                name: "/faq",
                page: () => const FaqScreen(),
                binding: FaqBinding()),
            GetPage(
                name: "/settings",
                page: () => SettingsScreen(),
                binding: SettingsBinding()),
            GetPage(
                name: "/favoris",
                page: () => const FavorisScreen(),
                binding: FavorisBinding()),
            GetPage(
                name: "/parrainages",
                page: () => const ParrainageScreen(),
                binding: ParrainageBinding()),
            GetPage(
                name: "/fidelityPoints",
                page: () => const FidelityScreen(),
                binding: FidelityBinding()),
            GetPage(name: "/mescommandes", page: () => const CommandeScreen()),
            GetPage(
                name: "/detailCommande",
                page: () => const CommandeDetailsScreen()),
            GetPage(name: "/login", page: () => const LoginScreen()),
            GetPage(name: "/signup", page: () => const SignUpScreen()),
            GetPage(
                name: "/otp", page: () => OtpScreen(), binding: OtpBinding()),
            GetPage(name: "/verified", page: () => PhoneVerifiedScreen()),
            GetPage(
                name: "/signup_username",
                page: () => const SignUpUsernameScreen()),
            GetPage(
              name: "/startQ&A",
              page: () => const QnAStartScreen(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
              name: "/blue_green",
              page: () => BlueGreenScreen(),
              binding: BlueGreenBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
              name: "/age",
              page: () => AgeScreen(),
              binding: AgeBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
                name: "/gender",
                page: () => GenderScreen(),
                transition: Transition.rightToLeft,
                binding: GenderBinding()),
            GetPage(
              name: "/select_allergy",
              page: () => SelectAllergyScreen(),
              transition: Transition.rightToLeft,
              binding: SelectAllergyBinding(),
            ),
            GetPage(
                name: "/smell",
                page: () => SmellScreen(),
                transition: Transition.rightToLeft,
                binding: SmellBinding()),
            GetPage(
              name: "/spec_allergy",
              page: () => SpecAllergyScreen(),
              binding: SpecAllergyBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
              name: "/besoin",
              page: () => BesoinScreen(),
              binding: BesoinBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
              name: "/visage",
              page: () => VisageScreen(),
              binding: VisageBinding(),
              transition: Transition.rightToLeft,
            ),
            GetPage(
                name: "/shippment_options",
                page: () => const ShippmentOptionsScreen(),
                binding: ShippmentOptionsBinding()),
            GetPage(
              name: "/dashboard",
              page: () => Root(),
              binding: RootBinding(),
            ),
            GetPage(
                name: "/home_fragment",
                page: () => const HomeFragement(),
                binding: HomeFragmentBinding()),
            GetPage(
                name: "/cart_fragment",
                page: () => const CartFragement(),
                binding: CartFragmentBinding()),
            GetPage(
                name: "/notifications",
                page: () => const NotificationScreen(),
                binding: NotificationBinding()),
            GetPage(
                name: "/other_profile",
                page: () => const OtherProfileScreen(),
                binding: OtherProfileBinding()),
            GetPage(
                name: "/other_profile_info",
                page: () => const OtherProfileInfoScreen(),
                binding: OtherProfileInfoBinding()),
            GetPage(
              name: "/drawer",
              page: () => const DrawerScreen(),
            ),
            GetPage(
                name: "/diagnosis_result",
                page: () => DiagnosisResultsScreen(),
                binding: DiagnosisResultBinding()),
            GetPage(
                name: "/payment_options",
                page: () => const PaymentOptionsScreen(),
                binding: PaymentOptionsBinding()),
            GetPage(
                name: "/order_confirmation",
                page: () => OrderConfirmationScreen(),
                binding: OrderConfirmationsBinding()),
            GetPage(
                name: "/payment_card_options",
                page: () => const PaymentCardOptionsScreen(),
                binding: PaymentCardOptionsBinding()),
            GetPage(
                name: "/recommanded_products",
                page: () => RecommandedProductsScreen(),
                binding: RecommandedProductsBinding()),
                GetPage(
                name: "/selectable_recommanded_products",
                page: () => SelectableRecommandedProductsScreen(),
                binding: SelectableRecommandedProductsBinding()),
            GetPage(
                name: "/recommanded_boxes",
                page: () => RecommandedBoxesScreen(),
                binding: RecommandedBoxesBinding()),
            */ /*GetPage(
              name: "/product_details",
              page: () => ProductDetailsScreen(),
              binding: ProductDetailsBinding(),
            ),*/ /*
          ],
          initialRoute: '/welcome',
          //  initialRoute: '/diagnosis_result',
        ),
        designSize: const Size(375, 812),
      ),*/
    );
  }
}
