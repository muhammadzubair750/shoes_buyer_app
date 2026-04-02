import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';

class FavoriteItemCard extends StatefulWidget {
  final String image;
  final String name;
  final String price;

  const FavoriteItemCard({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  State<FavoriteItemCard> createState() =>
      _FavoriteItemCardState();
}

class _FavoriteItemCardState
    extends State<FavoriteItemCard> {

  bool isFavorite = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [

          Image.asset(widget.image, height: 80),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  widget.price,
                  style: TextStyle(
                    color: AppColors.buttonColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: () {
              setState(() {
                isFavorite = !isFavorite;
              });
            },
            child: Icon(
              isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.redAccent,
            ),
          )
        ],
      ),
    );
  }
}
