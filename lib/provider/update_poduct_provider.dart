import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/model/update_product_model.dart';
import 'package:shoes_buyer_app/services/apis/api_service.dart';

class UpdateProductProvider with ChangeNotifier {
  bool loader = false;
  UpdateProductsModel? updateProductsModel;

  /// ================= UPDATE PRODUCT =================
  Future<bool> updateProduct({
    required String id,
    required String token,
    String? shoeName,
    String? shoeBrand,
    int? price,
    File? imageFile,
  }) async {
    try {
      loader = true;
      notifyListeners();

      // API call
      updateProductsModel = await MyAppiesServices.instance.updateProduct(
        id: id,
        token: token,
        shoeName: shoeName,
        shoeBrand: shoeBrand,
        price: price,
        imageFile: imageFile,
      );

      loader = false;
      notifyListeners();

      // Agar backend me product object null nahi hai, update successful
      if (updateProductsModel?.product != null) {
        return true;
      } else {
        if (updateProductsModel?.message != null) {
          debugPrint("Update Message: ${updateProductsModel!.message}");
        }
        return false;
      }
    } catch (e) {
      loader = false;
      notifyListeners();
      debugPrint("Update Exception: $e");
      return false;
    }
  }
}