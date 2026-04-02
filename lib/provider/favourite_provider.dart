import 'package:flutter/foundation.dart';
import 'package:shoes_buyer_app/services/apis/api_service.dart';

class FavouriteProvider with ChangeNotifier {
  bool loader = false;

  // Map<ProductId, ProductData> for favourite products
  Map<String, Map<String, dynamic>> favouriteProducts = {};

  // Toggle favourite for a product (can favourite/unfavourite multiple times)
  Future<void> toggleFavourite({
    required String token,
    required String productId,
    required Map<String, dynamic> productData,
  }) async {
    loader = true;
    notifyListeners();

    try {
      // API call to toggle favourite
      final response = await MyAppiesServices.instance.addFavourite(
        token: token,
        productId: productId,
      );

      loader = false;

      if (response != null && response.favourites != null) {
        // response.favourites contains all favourite IDs after toggle
        final favIds = response.favourites!;

        if (favIds.contains(productId)) {
          // product is now favourite
          favouriteProducts[productId] = productData;
        } else {
          // product is now unfavourite
          favouriteProducts.remove(productId);
        }

        notifyListeners();
      } else {
        // fallback: just toggle locally
        if (favouriteProducts.containsKey(productId)) {
          favouriteProducts.remove(productId);
        } else {
          favouriteProducts[productId] = productData;
        }
        notifyListeners();
      }
    } catch (e) {
      loader = false;
      if (kDebugMode) print("Toggle favourite error: $e");
    }
  }

  // Check if product is favourite
  bool isFavourite(String productId) {
    return favouriteProducts.containsKey(productId);
  }

  // Remove favourite locally (used in FavoriteScreen)
  void removeFavourite(String productId) {
    favouriteProducts.remove(productId);
    notifyListeners();
  }
}