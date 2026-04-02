import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';

class CartItemCard extends StatefulWidget {
  final String image;
  final String name;
  final String price;
  final String size;

  const CartItemCard({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.size,
  });

  @override
  State<CartItemCard> createState() => _CartItemCardState();
}

class _CartItemCardState extends State<CartItemCard> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [

          // 👟 Shoe Image
          Image.asset(widget.image, height: 80),

          const SizedBox(width: 15),

          // 🔹 Details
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
                  "Size: ${widget.size}",
                  style: const TextStyle(
                      color: Colors.white70),
                ),

                const SizedBox(height: 5),

                Text(
                  widget.price,
                  style: TextStyle(
                    color: AppColors.blackColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // 🔹 Quantity Selector
          Column(
            children: [

              GestureDetector(
                onTap: () {
                  setState(() {
                    quantity++;
                  });
                },
                child: const Icon(Icons.add,
                    color: Colors.white),
              ),

              const SizedBox(height: 5),

              Text(
                quantity.toString(),
                style:
                const TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 5),

              GestureDetector(
                onTap: () {
                  if (quantity > 1) {
                    setState(() {
                      quantity--;
                    });
                  }
                },
                child: const Icon(Icons.remove,
                    color: Colors.white),
              ),
            ],
          ),

          const SizedBox(width: 10),

          // 🗑 Delete Icon
          const Icon(Icons.delete_outline,
              color: Colors.redAccent),
        ],
      ),
    );
  }
}
