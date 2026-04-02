

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/provider/cart_provider.dart';
import 'package:shoes_buyer_app/services/apis/local/secure_storage_service.dart';
import '../../core/constant/app_colors.dart';
import 'package:shoes_buyer_app/model/get_all_product_model.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool isFavorite = false;
  String? token;

  @override
  void initState() {
    super.initState();
    loadToken();
  }

  Future<void> loadToken() async {
    token = await SecureStorageService.instance.getToken();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      body: Column(
        children: [
          /// TOP IMAGE
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                Center(
                  child: Image.network(
                    product.image ?? "",
                    width: 320,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.image_not_supported, size: 100);
                    },
                  ),
                ),

                Positioned(
                  top: 50,
                  left: 20,
                  child: _circleButton(
                    icon: Icons.arrow_back,
                    onTap: () => Navigator.pop(context),
                  ),
                ),

                Positioned(
                  top: 50,
                  right: 20,
                  child: _circleButton(
                    icon: isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? AppColors.buttonColor : Colors.black,
                    onTap: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

          /// DETAILS
          Expanded(
            flex: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 25),

              decoration: const BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),

              child: ListView(
                children: [
                  Text(
                    product.shoeBrand ?? "",
                    style: const TextStyle(fontSize: 14),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    product.shoeName ?? "",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "\$${product.price}",
                    style: const TextStyle(fontSize: 20),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: List.generate(
                      5,
                      (index) =>
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// PRICE + BUTTON
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Price", style: TextStyle(fontSize: 16)),

                          Text(
                            "\$${product.price}",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      SizedBox(
                        height: 54,
                        width: 170,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.buttonColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),

                          onPressed: () {
                            Provider.of<CartProvider>(context, listen: false)
                                .addToCart(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Added to cart!")),
                            );
                            Navigator.pushNamed(context, "/cartScreen");
                          },

                          child: const Text(
                                  "Add To Cart",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),


                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(10),

        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),

        child: Icon(icon, color: color ?? Colors.black),
      ),
    );
  }
}
