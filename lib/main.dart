import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/provider/auth_provider.dart';
import 'package:shoes_buyer_app/provider/cart_provider.dart';
import 'package:shoes_buyer_app/provider/favourite_provider.dart';
import 'package:shoes_buyer_app/provider/get_all_products_provider.dart';
import 'package:shoes_buyer_app/provider/post_product_provider.dart';
import 'package:shoes_buyer_app/provider/profile_provider.dart';
import 'package:shoes_buyer_app/provider/update_poduct_provider.dart';
import 'package:shoes_buyer_app/routes/app_routes.dart';
import 'package:shoes_buyer_app/routes/route_names.dart';
import 'package:shoes_buyer_app/screens/onboarding/onboarding_screen.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider(),),
        ChangeNotifierProvider(create: (_) => ProductProvider(),),
        ChangeNotifierProvider(create: (_) => GetAllProductsProvider()),
        ChangeNotifierProvider(create: (_) => UpdateProductProvider(),),
        ChangeNotifierProvider(create: (_) => FavouriteProvider(),),
        ChangeNotifierProvider(create: (_) => CartProvider()),

      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // theme: LightTheme.theme,
      // darkTheme: DarkTheme.theme,
      // themeMode: ThemeMode.system,
      title: 'Shoes Buyer App',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: OnboardingScreen(),
      initialRoute: RouteNames.onboarding,
      routes: AppRoutes.routes,
    );
  }
}


