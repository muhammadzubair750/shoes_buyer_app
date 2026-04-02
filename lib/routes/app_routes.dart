




import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/model/get_all_product_model.dart';
import 'package:shoes_buyer_app/routes/route_names.dart';
import 'package:shoes_buyer_app/screens/auth/forgot_password_screen.dart';
import 'package:shoes_buyer_app/screens/auth/login_screen.dart';
import 'package:shoes_buyer_app/screens/auth/signup_screen.dart';
import 'package:shoes_buyer_app/screens/best_seller/best_seller_screen.dart';
import 'package:shoes_buyer_app/screens/cart/cart_screen.dart';
import 'package:shoes_buyer_app/screens/checkout/checkout_screen.dart';
import 'package:shoes_buyer_app/screens/favorite/favorite_screen.dart';
import 'package:shoes_buyer_app/screens/home/home_screen.dart';
import 'package:shoes_buyer_app/screens/home/main_screen.dart';
import 'package:shoes_buyer_app/screens/onboarding/onboarding_screen.dart';
import 'package:shoes_buyer_app/screens/product_details/product_details_screen.dart';
import 'package:shoes_buyer_app/screens/profile/edit_profile_screen.dart';
import 'package:shoes_buyer_app/screens/profile/profile_screen.dart';
import 'package:shoes_buyer_app/screens/search/search_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {

    RouteNames.onboarding : (context) => OnboardingScreen(),
    RouteNames.signup : (context) => SignupScreen(),
    RouteNames.login : (context) => LoginScreen(),
    RouteNames.forgotPasswordScreen : (context) => ForgotPasswordScreen(),
    RouteNames.mainScreen : (context) => MainBottomNavigation(),
    RouteNames.home : (context) => HomeScreen(),
    RouteNames.details : (context) => ProductDetailsScreen(product: Product(),),
    RouteNames.favoriteScreen: (context) => FavoriteScreen(),
    RouteNames.cartScreen: (context) => CartScreen(),
    RouteNames.checkoutScreen: (context) => CheckoutScreen(),
    RouteNames.bestSellerScreen: (context) => BestSellerScreen(),
    RouteNames.profileScreen: (context) => ProfileScreen(),
    RouteNames.editProfileScreen: (context) => EditProfileScreen(),
    RouteNames.searchScreen: (context) => SearchScreen(),

  };
}