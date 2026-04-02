import 'package:shoes_buyer_app/model/get_all_product_model.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  Map<String, dynamic> toJson() => {
    "product": product.id,
    "quantity": quantity,
  };
}