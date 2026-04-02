import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/model/post_product_model.dart';
import 'package:shoes_buyer_app/services/apis/api_service.dart';


class ProductProvider extends ChangeNotifier {

  MyAppiesServices _service = MyAppiesServices.instance;

  bool _loading = false;

  bool get loading => _loading;

  PostProductsModel? productModel;

  Future<bool> uploadProduct({

    required String token,
    required String name,
    required String brand,
    required String color,
    required int price,
    required File imageFile,

  }) async {

    try {

      _loading = true;
      notifyListeners();

      productModel = await _service.postProduct(

        token: token,
        shoeName: name,
        shoeBrand: brand,
        shoeColor: color,
        price: price,
        imageFile: imageFile,

      );

      _loading = false;
      notifyListeners();

      return true;

    } catch (e) {

      _loading = false;
      notifyListeners();

      return false;

    }

  }

}