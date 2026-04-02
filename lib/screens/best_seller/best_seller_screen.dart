import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';

class BestSellerScreen extends StatelessWidget {
  const BestSellerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6), // light background
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "BEST SELLER",
          style:
          TextStyle(
              fontSize: 12,
              fontFamily: 'AirbnbCereal',
              fontWeight: FontWeight.w400,
              letterSpacing: 0,
              color: AppColors.buttonColor
          ),
        ),
        actions: [
          IconButton(
            icon: Image.asset('assets/images/Filter.png'),
            onPressed: () {
              Navigator.pushNamed(context, "/searchScreen");
            },
          ),
          SizedBox(width: 20,),
          IconButton(
            icon:  Image.asset('assets/images/search.png'),
            onPressed: () {
              Navigator.pushNamed(context, "/searchScreen");
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: bestSellerProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final product = bestSellerProducts[index];
            return _BestSellerCard(product: product);
          },
        ),
      ),
    );
  }
}

class _BestSellerCard extends StatelessWidget {
  final Map<String, dynamic> product;

  const _BestSellerCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 12,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Heart Icon
            Align(
              alignment: Alignment.topRight,
              child: Icon(
                Icons.favorite_border,
                color: Colors.grey.shade400,
              ),
            ),

            const SizedBox(height: 10),

            /// Product Image
            Expanded(
              child: Center(
                child: Image.asset(
                  product["image"],
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// Title
            Text(
              product["title"],
              style: const TextStyle(
                  fontSize: 16,
                  fontFamily: 'AirbnbCereal',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                  color: AppColors.headingTextColor
              ),
            ),

            const SizedBox(height: 4),

            /// Subtitle
            Text(
              product["subtitle"],
              style: TextStyle(
                  fontSize: 22,
                  fontFamily: 'AirbnbCereal',
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0,
                  color: AppColors.subHeadingTextColor
              ),
            ),

            const SizedBox(height: 8),

            /// Price + Cart Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$${product["price"]}",
                  style: const TextStyle(
                      fontSize: 16,
                      fontFamily: 'AirbnbCereal',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0,
                      color: AppColors.headingTextColor
                  ),
                ),

                Container(
                  height: 34,
                  width: 34,
                  decoration: const BoxDecoration(
                    color: Color(0xFF5B9EE1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    size: 18,
                    color: Colors.white,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// Dummy Data (Replace with your Provider data later)
//////////////////////////////////////////////////////////////

final List<Map<String, dynamic>> bestSellerProducts = [
  {
    "title": "Nike Air Max",
    "subtitle": "Men Running",
    "price": 120,
    "image": "assets/images/bestseller.png",
  },
  {
    "title": "Nike Jordan",
    "subtitle": "Basketball",
    "price": 150,
    "image": "assets/images/bestseller.png",
  },
  {
    "title": "Nike Club Max",
    "subtitle": "Sneakers",
    "price": 110,
    "image": "assets/images/bestseller.png",
  },
  {
    "title": "Nike Air Zoom",
    "subtitle": "Training",
    "price": 130,
    "image": "assets/images/bestseller.png",
  },
];
