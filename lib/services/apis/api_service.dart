
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shoes_buyer_app/model/add_to_cart_model.dart';
import 'package:shoes_buyer_app/model/favourite_product_model.dart';
import 'package:shoes_buyer_app/model/get_all_product_model.dart';
import 'package:shoes_buyer_app/model/login_model.dart';
import 'package:shoes_buyer_app/model/post_product_model.dart';
import 'package:shoes_buyer_app/model/signup_model.dart';
import 'package:shoes_buyer_app/model/update_product_model.dart';

class MyAppiesServices {
  MyAppiesServices._();
  static final MyAppiesServices _instance = MyAppiesServices._();
  static MyAppiesServices get instance => _instance;

Future<SignupModel> getSignup(String name, String email, String password)async{
  try{
    var headers = {
      'Content-Type': 'application/json'
    };
    var request = http.Request('POST', Uri.parse('https://shoes-shop-backend-practice-production.up.railway.app/api/auth/signup'));
    request.body = json.encode({
      "name": name,
      "email": email,
      "password": password,
    });
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 201) {
      var responseBody = await response.stream.bytesToString();
      return SignupModel.fromRawJson(responseBody);
    }
    else {
      if (kDebugMode) {
        print(response.reasonPhrase);
      }
    }

  }catch(e){
    throw Exception(e.toString());

  }
  return SignupModel();
}

Future<LoginModel> getLogin(String email, String password)async{
  try{

    var headers = {
      'Content-Type': 'application/json'
    };
    var request = http.Request('POST', Uri.parse('https://shoes-shop-backend-practice-production.up.railway.app/api/auth/login'));
    request.body = json.encode({
      "email": email,
      "password": password ,
    });
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var responseBody = await response.stream.bytesToString();
      return LoginModel.fromRawJson(responseBody);
    }
    else {
      if (kDebugMode) {
        print(response.reasonPhrase);
      }
    }

  }catch(e){
    throw Exception(e.toString());
  }
  return LoginModel();
}

  Future<PostProductsModel> postProduct({

    required String token,
    required String shoeName,
    required String shoeBrand,
     String? shoeColor,
    required int price,
    required File imageFile,

  }) async {

    try {
      var headers = {
        'Authorization': 'Bearer $token',
      };
      var request = http.MultipartRequest('POST', Uri.parse('https://shoes-shop-backend-practice-production.up.railway.app/api/products'));
      request.fields.addAll({
        'shoeName': shoeName,
        'shoeBrand': shoeBrand,
        'shoeColor': ? shoeColor,
        'price': price.toString(),
      });
      if (shoeColor != null && shoeColor.isNotEmpty) {
        request.fields['shoeColor'] = shoeColor;
      }

      request.files.add(await http.MultipartFile.fromPath(
          'image',
          imageFile.path
      ));
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var responseBody = await response.stream.bytesToString();
        return PostProductsModel.fromRawJson(responseBody);
      }
      else {
        if (kDebugMode) {
          print(response.reasonPhrase);
        }
      }

    }
    catch (e) {

      if (kDebugMode) {
        print("Exception: $e");
      }}

    return PostProductsModel();


  }


Future<GetAllProductsModel>getAllProducts({int page = 1, int limit = 10})async{

  try{
    var request = http.Request('GET', Uri.parse('https://shoes-shop-backend-practice-production.up.railway.app/api/products?page=$page&limit=$limit'));


    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var responseBody = await response.stream.bytesToString();
      return GetAllProductsModel.fromRawJson(responseBody);
    }
    else {
      if (kDebugMode) {
        print(response.reasonPhrase);
      }
    }
  }catch(e){
    if (kDebugMode) {
      print('Get All Products Api Error --> $e');
    }
  }
  return GetAllProductsModel();
}

  Future<UpdateProductsModel> updateProduct({required String id, required String token, String? shoeName, String? shoeBrand, int? price, File? imageFile,}) async {
    try {
      var headers = {
        'Authorization': 'Bearer $token',
      };

      var request = http.MultipartRequest(
          'PUT',
          Uri.parse(
              'https://shoes-shop-backend-practice-production.up.railway.app/api/products/$id'));

      // Optional fields handling
      if (shoeName != null && shoeName.isNotEmpty) {
        request.fields['shoeName'] = shoeName;
      }
      if (shoeBrand != null && shoeBrand.isNotEmpty) {
        request.fields['shoeBrand'] = shoeBrand;
      }
      if (price != null) {
        request.fields['price'] = price.toString();
      }

      // Image optional
      if (imageFile != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'image',
          imageFile.path,
        ));
      }

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var responseBody = await response.stream.bytesToString();
        if (kDebugMode) print("Update Response: $responseBody");
        return UpdateProductsModel.fromRawJson(responseBody);
      } else {
        if (kDebugMode) {
          print(
            "Update Failed: ${response.statusCode} - ${response.reasonPhrase}");
        }
      }
    } catch (e) {
      if (kDebugMode) print("Update Exception: $e");
      throw Exception(e.toString());
    }

    return UpdateProductsModel();
  }

  Future<FavouriteProductModel> addFavourite({required String token, required String productId,}) async {

    var request = http.Request(
      'POST',
      Uri.parse('https://shoes-shop-backend-practice-production.up.railway.app/api/user/favourite'),
    );

    request.headers.addAll({
      "Content-Type": "application/json",
      "Authorization": "Bearer $token"
    });

    request.body = jsonEncode({
      "productId": productId
    });

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {

      var body = await response.stream.bytesToString();

      return FavouriteProductModel.fromRawJson(body);

    }

    return FavouriteProductModel();
  }



  Future<bool> removeCartItem({required String token, required String cartId,}) async {

    try {

      var request = http.Request(
        'DELETE',
        Uri.parse(
          'https://shoes-shop-backend-practice-production.up.railway.app/api/user/cart/$cartId',
        ),
      );

      request.headers.addAll({
        "Authorization": "Bearer $token"
      });

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {

        if (kDebugMode) {
          print("Cart Item Deleted");
        }

        return true;
      }

    } catch (e) {

      if (kDebugMode) {
        print("Remove Cart Error: $e");
      }

    }

    return false;
  }

  Future<bool> updateCartQuantity({required String token, required String cartId, required int quantity,}) async {

    try {

      var request = http.Request(
        'PATCH',
        Uri.parse(
          'https://shoes-shop-backend-practice-production.up.railway.app/api/user/cart/$cartId',
        ),
      );

      request.headers.addAll({
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      });

      request.body = jsonEncode({
        "quantity": quantity
      });

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {

        if (kDebugMode) {
          print("Quantity Updated");
        }

        return true;
      }

    } catch (e) {

      if (kDebugMode) {
        print("Update Qty Error: $e");
      }

    }

    return false;
  }


  // Future<AddToCartModel> addToCart({required String token, required String productId, required int quantity,}) async {
  //
  //   try {
  //
  //     var headers = {
  //       'Authorization': 'Bearer ${token?.trim()}',
  //       'Content-Type': 'application/json',
  //       // 'Accept': 'application/json',
  //     };
  //
  //     var request = http.Request(
  //       'POST',
  //       Uri.parse(
  //           'https://shoes-shop-backend-practice-production.up.railway.app/api/user/cart'),
  //     );
  //
  //     request.body = json.encode({
  //       "productId": productId,
  //       "quantity": quantity
  //     });
  //
  //     request.headers.addAll(headers);
  //
  //     http.StreamedResponse response = await request.send();
  //
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //
  //       var responseBody = await response.stream.bytesToString();
  //
  //       if (kDebugMode) {
  //         print("Add To Cart Response: $responseBody");
  //       }
  //
  //       return AddToCartModel.fromRawJson(responseBody);
  //
  //     } else {
  //
  //       if (kDebugMode) {
  //         print("Add To Cart Failed: ${response.statusCode}");
  //       }
  //
  //     }
  //
  //   } catch (e) {
  //
  //     if (kDebugMode) {
  //       print("Add To Cart Exception: $e");
  //     }
  //
  //     throw Exception(e.toString());
  //   }
  //
  //   return AddToCartModel();
  // }

  // Future<AddToCartModel> getCart(String token) async {
  //
  //   try {
  //
  //     var request = http.Request(
  //       'GET',
  //       Uri.parse(
  //           'https://shoes-shop-backend-practice-production.up.railway.app/api/user/cart'),
  //     );
  //
  //     request.headers.addAll({
  //       "Authorization": "Bearer $token"
  //     });
  //
  //     http.StreamedResponse response = await request.send();
  //
  //     if (response.statusCode == 200) {
  //
  //       var body = await response.stream.bytesToString();
  //
  //       if (kDebugMode) {
  //         print("Get Cart Response: $body");
  //       }
  //
  //       return AddToCartModel.fromRawJson(body);
  //
  //     }
  //
  //   } catch (e) {
  //
  //     if (kDebugMode) {
  //       print("Get Cart Error: $e");
  //     }
  //
  //   }
  //
  //   return AddToCartModel();
  // }

}


