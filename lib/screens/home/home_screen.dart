import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/model/get_all_product_model.dart';
import 'package:shoes_buyer_app/provider/cart_provider.dart';
import 'package:shoes_buyer_app/provider/favourite_provider.dart';
import 'package:shoes_buyer_app/provider/get_all_products_provider.dart';
import 'package:shoes_buyer_app/screens/update_product/update_product_screen.dart';
import 'package:shoes_buyer_app/services/apis/local/secure_storage_service.dart';
import '../../core/constant/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ScrollController scrollController = ScrollController();
  int selectedBrandIndex = 0;
  final TextEditingController searchController = TextEditingController();
  String? token;

  Future<void> loadToken() async {
    String? savedToken = await SecureStorageService.instance.getToken();
    if (!mounted) return;
    setState(() {
      token = savedToken;
    });
  }

  final List<Map<String, String>> brands = [
    {"name": "Nike", "image": "assets/images/Vector.png"},
    {"name": "Puma", "image": "assets/images/Vector.png"},
    {"name": "UA", "image": "assets/images/Vector.png"},
    {"name": "Adidas", "image": "assets/images/Vector.png"},
    {"name": "Converse", "image": "assets/images/Vector.png"},
  ];

  @override
  void initState() {
    super.initState();
    loadToken();
    Future.microtask(() {
      Provider.of<GetAllProductsProvider>(context, listen: false)
          .getAllProducts();
    });
    scrollController.addListener(() {
      final provider =
      Provider.of<GetAllProductsProvider>(context, listen: false);
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        // scroll bottom ke pass
        if (!provider.loader && provider.hasMoreData) {
          provider.getAllProducts(); // next page load
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final getAllProvider = Provider.of<GetAllProductsProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: getAllProvider.loader && getAllProvider.productsList.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ListView(
            controller: scrollController,
            children: [
              const SizedBox(height: 10),
              _topBar(),
              const SizedBox(height: 20),
              _searchBar(),
              const SizedBox(height: 25),
              _brandList(),
              const SizedBox(height: 25),
              _sectionTitle("Popular Shoes"),
              const SizedBox(height: 15),
              SizedBox(
                height: 201,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: getAllProvider.productsList.length,
                  itemBuilder: (context, index) {
                    final product = getAllProvider.productsList[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: _productCard(product),
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
              _sectionTitle("New Arrivals"),
              const SizedBox(height: 15),
              ListView.builder(
                itemCount: getAllProvider.productsList.length +
                    (getAllProvider.hasMoreData ? 1 : 0),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  // agar last item hai aur more data hai to loader show karo
                  if (index < getAllProvider.productsList.length) {
                    final product = getAllProvider.productsList[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: _arrivalCard(product, index),
                    );
                  } else {
                    // last item aur more data loading
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= SEARCH BAR =================
  Widget _searchBar() {
    return Container(
      height: 48,
      width: 335,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        controller: searchController,
        onChanged: (value) {
          debugPrint("Search: $value");
        },
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search, color: AppColors.subHeadingTextColor),
          hintText: "Looking for shoes",
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15),
        ),
        onTap: () {
          Navigator.pushNamed(context, "/searchScreen");
        },
      ),
    );
  }

  // ================= BRAND LIST =================
  Widget _brandList() {
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: brands.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedBrandIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedBrandIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 15),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.buttonColor : Colors.white,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                children: [
                  Image.asset(
                    brands[index]["image"]!,
                    height: 16,
                    color: isSelected ? Colors.white : null,
                  ),
                  if (isSelected) ...[
                    const SizedBox(width: 8),
                    Text(
                      brands[index]["name"]!,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.headingTextColor,
                      ),
                    )
                  ]
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ================= PRODUCT CARD =================
  Widget _productCard(Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/details", arguments: product);
      },
      child: Container(
        width: 157,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 90,
              width: double.infinity,
              alignment: Alignment.center,
              child: Image.network(
                product.image.toString(),
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.image_not_supported),
              ),
            ),
            const SizedBox(height: 10),
            Text(product.shoeName ?? "Shoe Name"),
            const SizedBox(height: 5),
            Text("\$${product.price ?? 0}"),
          ],
        ),
      ),
    );
  }

  // ================= ARRIVAL CARD =================
  Widget _arrivalCard(Product product, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/details", arguments: product);
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.shoeBrand ?? "Brand"),
                  const SizedBox(height: 5),
                  Text(product.shoeName ?? "Name"),
                  const SizedBox(height: 5),
                  Text("\$${product.price ?? 0}"),
                ],
              ),
            ),
            const SizedBox(width: 15),
            Image.network(product.image ?? "", height: 100, width: 100),
            Column(
              children: [
                IconButton(
                  icon: Icon(
                    Provider.of<FavouriteProvider>(context).isFavourite(product.id!)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.red,
                  ),
                  onPressed: () async {
                    if (token == null) return;

                    final favouriteProvider =
                    Provider.of<FavouriteProvider>(context, listen: false);

                    await favouriteProvider.toggleFavourite(
                      token: token!,
                      productId: product.id!,
                      productData: {
                        "id": product.id,
                        "title": product.shoeName,
                        "price": product.price ?? 0.0,
                        "image": product.image ?? "",
                      },
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () async {
                    if (token == null) return;
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => UpdateProductScreen(
                          product: product,
                          token: token!,
                        ),
                      ),
                    );

                    if (result == true) {
                      Provider.of<GetAllProductsProvider>(context,
                          listen: false)
                          .getAllProducts();
                    }
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    Provider.of<GetAllProductsProvider>(context, listen: false)
                        .removeProductByIndex(index);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar() {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, "/profileScreen");
          },
          child: Image.asset(
            'assets/images/Icon (1).png',
            height: 44,
            width: 44,
          ),
        ),
        const SizedBox(width: 50),
        Column(
          children: [
          const Text(
              "Store location",
              style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'AirbnbCereal',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                  color: AppColors.headingTextColor
              ),
            ),
            Row(
              children: [
                const Icon(Icons.location_on, size: 14, color: Colors.red),
                Text(
                  "Mondolibug, Sylhet",
                  style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'AirbnbCereal',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0,
                      color: AppColors.headingTextColor
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(width: 30),

        //Cart Badge Counter (AppBar)  ✅ Ab cart badge automatically update hoga.
        // Consumer<CartProvider>(
        //   builder: (context, cartProvider, child) {
        //
        //     return Stack(
        //       children: [
        //
        //         IconButton(
        //           icon: const Icon(Icons.shopping_cart),
        //           onPressed: () {
        //             Navigator.pushNamed(context, "/cartScreen");
        //           },
        //         ),
        //
        //         if (cartProvider.cartCount > 0)
        //           Positioned(
        //             right: 5,
        //             top: 5,
        //             child: Container(
        //               padding: const EdgeInsets.all(4),
        //               decoration: const BoxDecoration(
        //                 color: Colors.red,
        //                 shape: BoxShape.circle,
        //               ),
        //               child: Text(
        //                 cartProvider.cartCount.toString(),
        //                 style: const TextStyle(
        //                   color: Colors.white,
        //                   fontSize: 12,
        //                 ),
        //               ),
        //             ),
        //           ),
        //       ],
        //     );
        //   },
        // ),

      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title,
        style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.headingTextColor));
  }
}