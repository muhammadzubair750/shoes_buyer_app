
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/model/get_all_product_model.dart';
import 'package:shoes_buyer_app/provider/get_all_products_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  /// search controller
  final TextEditingController _searchController =
  TextEditingController();

  /// filtered list
  List<Product> filteredProducts = [];

  //////////////////////////////////////////////////////
  /// INIT STATE
  //////////////////////////////////////////////////////
  @override
  void initState() {
    super.initState();

    /// call API after screen load
    Future.microtask(() async {

      final provider =
      Provider.of<GetAllProductsProvider>(
        context,
        listen: false,
      );

      await provider.getAllProducts();

      /// set initial products
      filteredProducts =
          provider.getAllProductsModel?.products ?? [];

      setState(() {});
    });
  }

  //////////////////////////////////////////////////////
  /// DISPOSE
  //////////////////////////////////////////////////////
  @override
  void dispose() {

    _searchController.dispose();

    super.dispose();
  }

  //////////////////////////////////////////////////////
  /// SEARCH FUNCTION
  //////////////////////////////////////////////////////
  void searchProducts(String query) {

    final provider =
    Provider.of<GetAllProductsProvider>(
      context,
      listen: false,
    );

    final allProducts =
        provider.getAllProductsModel?.products ?? [];

    if (query.isEmpty) {

      filteredProducts = allProducts;

    } else {

      filteredProducts =
          allProducts.where((product) {

            final title =
                product.shoeName
                    ?.toLowerCase() ?? "";

            return title.contains(
              query.toLowerCase(),
            );

          }).toList();

    }

    setState(() {});
  }

  //////////////////////////////////////////////////////
  /// UI
  //////////////////////////////////////////////////////
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFFF6F6F6),

      appBar: AppBar(

        backgroundColor: Colors.white,

        elevation: 0,

        title: const Text(
          "Search",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

      ),

      body: Column(

        children: [

          //////////////////////////////////////
          /// SEARCH BAR
          //////////////////////////////////////
          Padding(

            padding:
            const EdgeInsets.all(16),

            child: Container(

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                BorderRadius.circular(30),

              ),

              child: TextField(

                controller:
                _searchController,

                onChanged:
                searchProducts,

                decoration:
                InputDecoration(

                  hintText:
                  "Search shoes",

                  prefixIcon:
                  const Icon(
                      Icons.search),

                  suffixIcon:
                  IconButton(

                    icon: const Icon(
                        Icons.clear),

                    onPressed: () {
                      Navigator.pop(context);
                      _searchController
                          .clear();

                      searchProducts("");

                    },

                  ),

                  border:
                  InputBorder.none,

                  contentPadding:
                  const EdgeInsets
                      .symmetric(
                    vertical: 14,
                  ),

                ),

              ),

            ),

          ),

          //////////////////////////////////////
          /// PRODUCT LIST
          //////////////////////////////////////
          Expanded(

            child: Consumer<
                GetAllProductsProvider>(

              builder:
                  (context,
                  provider,
                  child) {

                /// loading
                if (provider.loader) {

                  return const Center(

                    child:
                    CircularProgressIndicator(),

                  );

                }

                /// empty state
                if (filteredProducts
                    .isEmpty) {

                  return _emptyResult();

                }

                /// product list
                return ListView.builder(

                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal: 16,
                  ),

                  itemCount:
                  filteredProducts
                      .length,

                  itemBuilder:
                      (context,
                      index) {

                    final product =
                    filteredProducts[
                    index];

                    return _searchItem(
                        product);

                  },

                );

              },

            ),

          ),

        ],

      ),

    );

  }

  //////////////////////////////////////////////////////
  /// PRODUCT ITEM UI
  //////////////////////////////////////////////////////
  Widget _searchItem(Product product) {

    return Container(

      margin:
      const EdgeInsets.only(
          bottom: 15),

      padding:
      const EdgeInsets.all(14),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(
            18),

        boxShadow: [

          BoxShadow(

            color: Colors.grey
                .withOpacity(0.1),

            blurRadius: 10,

            offset:
            const Offset(0, 4),

          ),

        ],

      ),

      child: Row(

        children: [

          //////////////////////////////////
          /// IMAGE
          //////////////////////////////////
          Container(

            height: 70,
            width: 70,

            decoration:
            BoxDecoration(

              borderRadius:
              BorderRadius
                  .circular(10),

              color: Colors
                  .grey[200],

            ),

            child: ClipRRect(

              borderRadius:
              BorderRadius
                  .circular(10),

              child: Image.network(

                product.image ??
                    "",

                fit: BoxFit.cover,

                errorBuilder:
                    (context,
                    error,
                    stackTrace) {

                  return const Icon(
                    Icons.image,
                  );

                },

              ),

            ),

          ),

          const SizedBox(
              width: 12),

          //////////////////////////////////
          /// NAME + PRICE
          //////////////////////////////////
          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment
                  .start,

              children: [

                Text(

                  product.shoeName ??
                      "No Name",

                  style:
                  const TextStyle(

                    fontSize: 16,

                    fontWeight:
                    FontWeight
                        .bold,

                  ),

                ),

                const SizedBox(
                    height: 6),

                Text(

                  "\$${product.price ?? 0}",

                  style:
                  const TextStyle(

                    color:
                    Color(
                        0xFF5B9EE1),

                    fontWeight:
                    FontWeight
                        .bold,

                  ),

                ),

              ],

            ),

          ),

          //////////////////////////////////
          /// ARROW
          //////////////////////////////////
          const Icon(

            Icons.arrow_forward_ios,

            size: 16,

            color: Colors.grey,

          ),

        ],

      ),

    );

  }

  //////////////////////////////////////////////////////
  /// EMPTY UI
  //////////////////////////////////////////////////////
  Widget _emptyResult() {

    return const Center(

      child: Column(

        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(
            Icons.search_off,
            size: 80,
            color: Colors.grey,
          ),

          SizedBox(height: 16),

          Text(

            "No shoes found",

            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),

          ),

        ],

      ),

    );

  }

}