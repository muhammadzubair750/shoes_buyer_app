

import 'dart:core';

import 'package:flutter/cupertino.dart';
import 'package:shoes_buyer_app/model/get_all_product_model.dart';
import 'package:shoes_buyer_app/services/apis/api_service.dart';

class GetAllProductsProvider with ChangeNotifier{
  bool loader = false;           // first time loading
  bool isLoadMore= false;    // scroll ke waqt loading

  int page = 1;    // current page
  int limit = 10;  // per page kitne products
  bool hasMoreData = true;    // agar data khatam ho jaye to false ho jayega : else new data ko add kr tay jana 10 show hongi agy

  List<Product> productsList = [];  // sari products list

  GetAllProductsModel? getAllProductsModel;

  Future<void> getAllProducts()async {

    if(!hasMoreData || loader || isLoadMore) return; // agar data khatam ho gaya to API dobara call nahi hogi

    if(page == 1){
      loader = true;
      productsList.clear();
    } else{
      isLoadMore = true;
    }

    notifyListeners();

    final data = await MyAppiesServices.instance.getAllProducts(page: page, limit: limit);
    List<Product> newProducts = data.products ?? [];
    if(newProducts.isNotEmpty){
      productsList.addAll(newProducts);   // purani list me new data add ho raha hai jo List Bani thi mainy productList kay Name say

      page++;  // next API call ke liye page increase
    }else{
      hasMoreData = false;   // agar empty list ayi to matlab data khatam
    }

    loader = false;
    isLoadMore = false;
    notifyListeners();
  }

  void removeProductByIndex(int index) {
    productsList.removeAt(index);
    notifyListeners();
  }

}