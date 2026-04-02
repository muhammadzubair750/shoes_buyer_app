




import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void showToast(String msg, {bool isError = false}) {
  Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: isError ? Colors.red : Colors.green,
      textColor: Colors.white,
      fontSize: 16.0
  );
}

// showToast("Signup Successfully");
// showToast("Fill all the form fields", isError: true);





//
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:shoes_buyer_app/model/get_all_product_model.dart';
// import 'package:shoes_buyer_app/provider/get_all_products_provider.dart';
// import '../../core/constant/app_colors.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//
//   int selectedBrandIndex = 0;
//   final TextEditingController searchController = TextEditingController();
//
//
//
//
//   final List<Map<String, String>> brands = [
//     {"name": "Nike", "image": "assets/images/Vector.png"},
//     {"name": "Puma", "image": "assets/images/Vector.png"},
//     {"name": "UA", "image": "assets/images/Vector.png"},
//     {"name": "Adidas", "image": "assets/images/Vector.png"},
//     {"name": "Converse", "image": "assets/images/Vector.png"},
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//
//     Future.microtask(() {
//       Provider.of<GetAllProductsProvider>(context, listen: false)
//           .getAllProducts();
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     final getAllProvider = Provider.of<GetAllProductsProvider>(context);
//
//     return Scaffold(
//       backgroundColor: AppColors.backgroundColor,
//       body: getAllProvider.loader ? const Center(
//         child: CircularProgressIndicator(),
//       ) : SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           child: ListView(
//             children: [
//               const SizedBox(height: 10),
//               _topBar(),
//               const SizedBox(height: 20),
//
//               /// ✅ Working Search Field
//               _searchBar(),
//
//               const SizedBox(height: 25),
//
//               /// ✅ Updated Brand List
//               _brandList(),
//
//               const SizedBox(height: 25),
//
//               _sectionTitle("Popular Shoes"),
//               const SizedBox(height: 15),
//
//               SizedBox(
//                 height: 201,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: getAllProvider.getAllProductsModel?.products?.length ?? 0,
//                   itemBuilder: (context, index) {
//                     final product = getAllProvider.getAllProductsModel!.products![index];
//                     return Padding(
//                       padding: const EdgeInsets.only(right: 15),
//                       child: _productCard(
//                           product
//                       ),
//                     );
//                   },
//                 ),
//               ),
//
//               const SizedBox(height: 30),
//
//               _sectionTitle("New Arrivals"),
//               const SizedBox(height: 15),
//
//               ListView.builder(
//                 itemCount: getAllProvider.getAllProductsModel?.products?.length ?? 0,
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemBuilder: (context, index) {
//                   final product = getAllProvider.getAllProductsModel!.products![index];
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 15),
//                     child: _arrivalCard(product),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//   // ================= SEARCH =================
//   Widget _searchBar() {
//     return Container(
//       height: 48,
//       width: 335,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: TextField(
//         controller: searchController,
//         onChanged: (value) {
//           debugPrint("Search: $value");
//         },
//         decoration: const InputDecoration(
//           prefixIcon: Icon(Icons.search,
//               color: AppColors.subHeadingTextColor),
//           hintText: "Looking for shoes",
//           hintStyle:
//           TextStyle(
//               fontSize: 14,
//               fontFamily: 'AirbnbCereal',
//               fontWeight: FontWeight.w400,
//               letterSpacing: 0,
//               color: AppColors.subHeadingTextColor
//           ),
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.symmetric(vertical: 15),
//         ),
//         onTap: (){
//           Navigator.pushNamed(context, "/searchScreen");
//         },
//       ),
//     );
//   }
//   // ================= BRAND LIST =================
//   Widget _brandList() {
//     return SizedBox(
//       height: 44,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: brands.length,
//         itemBuilder: (context, index) {
//
//           bool isSelected = selectedBrandIndex == index;
//
//           return GestureDetector(
//             onTap: () {
//               setState(() {
//                 selectedBrandIndex = index;
//               });
//             },
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               margin: const EdgeInsets.only(right: 15),
//               padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//               decoration: BoxDecoration(
//                 color: isSelected
//                     ? AppColors.buttonColor
//                     : Colors.white,
//                 borderRadius: BorderRadius.circular(40),
//               ),
//               child: Row(
//                 children: [
//
//                   /// Brand Image
//                   Image.asset(
//                     brands[index]["image"]!,
//                     height: 16,
//                     color: isSelected ? Colors.white : null,
//                   ),
//
//                   /// Show name only if selected
//                   if (isSelected) ...[
//                     const SizedBox(width: 8),
//                     Text(
//                       brands[index]["name"]!,
//                       style: const TextStyle(
//                           fontSize: 14,
//                           fontFamily: 'AirbnbCereal',
//                           fontWeight: FontWeight.w500,
//                           letterSpacing: 0,
//                           color: AppColors.headingTextColor
//                       ),
//                     )
//                   ]
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//   // ================= OTHER WIDGETS (UNCHANGED DESIGN) =================
//   Widget _topBar() {
//     return Row(
//       children: [
//         GestureDetector(
//             onTap: (){
//               Navigator.pushNamed(context, "/profileScreen");
//             },
//             child: Image.asset('assets/images/Icon (1).png',
//               height: 44,
//               width: 44,
//             )),
//         const SizedBox(width: 50),
//         const Icon(Icons.location_on, size: 14, color: Colors.red),
//         const SizedBox(width: 6),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: const [
//             Text(
//               "Store location",
//               style: TextStyle(
//                   fontSize: 12,
//                   fontFamily: 'AirbnbCereal',
//                   fontWeight: FontWeight.w400,
//                   letterSpacing: 0,
//                   color: AppColors.subHeadingTextColor
//               ),
//             ),
//             Text(
//               "Mondolibug, Sylhet",
//               style: TextStyle(
//                   fontSize: 14,
//                   fontFamily: 'AirbnbCereal',
//                   fontWeight: FontWeight.w500,
//                   letterSpacing: 0,
//                   color: AppColors.headingTextColor
//               ),
//             ),
//           ],
//         ),
//         const Spacer(),
//         GestureDetector(
//             onTap: (){
//               Navigator.pushNamed(context, "/bestSellerScreen");
//             },
//             child: Image.asset('assets/images/bag.png',
//               height: 44,
//               width: 44,
//             )),
//       ],
//     );
//   }
//   Widget _sectionTitle(String title) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//               fontSize: 16,
//               fontFamily: 'AirbnbCereal',
//               fontWeight: FontWeight.w500,
//               letterSpacing: 0,
//               color: AppColors.headingTextColor
//           ),
//         ),
//         GestureDetector(
//           onTap: (){
//
//           },
//           child: const Text(
//             "See all",
//             style: TextStyle(
//                 fontSize: 13,
//                 fontFamily: 'AirbnbCereal',
//                 fontWeight: FontWeight.w400,
//                 letterSpacing: 0,
//                 color: AppColors.buttonColor
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//   Widget _productCard(Product product) {
//     return GestureDetector(
//       onTap: () {
//         debugPrint("Product Clicked");
//         Navigator.pushNamed(context, "/details", arguments: product);
//       },
//       child: Container(
//         width: 157,
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: AppColors.whiteColor,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               height: 90,
//               width: double.infinity,
//               alignment: Alignment.center,
//               child: Image.network(
//                 product.image.toString(),
//                 fit: BoxFit.contain, // ✅ same proportion, no distortion
//                 errorBuilder: (context, error, stackTrace) {
//                   return const Icon(Icons.image_not_supported);
//                 },
//               ),
//             ),
//
//             const SizedBox(height: 10),
//             const Text(
//               "BEST SELLER",
//               style:
//               TextStyle(
//                   fontSize: 12,
//                   fontFamily: 'AirbnbCereal',
//                   fontWeight: FontWeight.w400,
//                   letterSpacing: 0,
//                   color: AppColors.buttonColor
//               ),
//             ),
//             const SizedBox(height: 5),
//             Text(product.shoeName ?? "Shoe Name",
//               maxLines: 1,
//               style: const TextStyle(
//                   fontSize: 16,
//                   fontFamily: 'AirbnbCereal',
//                   fontWeight: FontWeight.w500,
//                   letterSpacing: 0,
//                   color: AppColors.headingTextColor
//               ),),
//             const SizedBox(height: 5),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(product.price.toString(),style: TextStyle(
//                     fontSize: 14,
//                     fontFamily: 'AirbnbCereal',
//                     fontWeight: FontWeight.w500,
//                     letterSpacing: 0,
//                     color: AppColors.headingTextColor
//                 ),),
//                 GestureDetector(
//                   onTap: () {
//                     debugPrint("Add Clicked");
//                     Navigator.pushNamed(context, "/details", arguments: product);
//
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: BoxDecoration(
//                       color: AppColors.buttonColor,
//                       borderRadius: BorderRadius.only(topLeft: Radius.circular(10) ,  bottomRight: Radius.circular(10)),
//                     ),
//                     child: const Icon(Icons.add,
//                         color: Colors.white, size: 14),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   Widget _arrivalCard(Product product) {
//     return GestureDetector(
//       onTap: (){
//         Navigator.pushNamed(context, "/details",arguments: product);
//       },
//       child: Container(
//         padding: const EdgeInsets.all(15),
//         decoration: BoxDecoration(
//           color: AppColors.whiteColor,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     product.shoeBrand ?? "Brand",
//                     style:
//                     const TextStyle(
//                         fontSize: 12,
//                         fontFamily: 'AirbnbCereal',
//                         fontWeight: FontWeight.w500,
//                         letterSpacing: 0,
//                         color: AppColors.buttonColor
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     product.shoeName.toString(),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontFamily: 'AirbnbCereal',
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text("\$${product.price ?? 0}", style: TextStyle(
//                       fontSize: 16,
//                       fontFamily: 'AirbnbCereal',
//                       fontWeight: FontWeight.w500,
//                       letterSpacing: 0,
//                       color: AppColors.headingTextColor
//                   ),),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 15),
//             Image.network(product.image ?? "", height: 100,width: 100)
//           ],
//
//         ),
//       ),
//     );
//   }
//
// }
