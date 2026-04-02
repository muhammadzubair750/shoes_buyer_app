import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';
import 'package:shoes_buyer_app/provider/favourite_provider.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {

  @override
  Widget build(BuildContext context) {
    final favouriteProvider = Provider.of<FavouriteProvider>(context);
    final favorites = favouriteProvider.favouriteProducts.values.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          "Favorites",
          style: TextStyle(
              fontSize: 16,
              fontFamily: 'AirbnbCereal',
              fontWeight: FontWeight.w500,
              letterSpacing: 0,
              color: AppColors.headingTextColor
          ),
        ),
      ),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet!", style: TextStyle(color: Colors.grey)))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final item = favorites[index];
          return _favoriteItemCard(item, index, favouriteProvider);
        },
      ),
    );
  }

  Widget _favoriteItemCard(Map<String, dynamic> item, int index, FavouriteProvider favouriteProvider) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 12,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.network(
            item["image"],
            height: 80,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item["title"], style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'AirbnbCereal',
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                    color: AppColors.headingTextColor)),
                const SizedBox(height: 6),
                Text("\$${(item["price"]).toStringAsFixed(2)}", style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'AirbnbCereal',
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                    color: AppColors.headingTextColor)),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              favouriteProvider.removeFavourite(item["id"]);
            },
            child: const Icon(Icons.favorite, color: Color(0xFF5B9EE1)),
          ),
        ],
      ),
    );
  }


}