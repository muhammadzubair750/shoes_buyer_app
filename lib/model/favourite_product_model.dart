
import 'dart:convert';

class FavouriteProductModel {
  String? message;
  List<String>? favourites;

  FavouriteProductModel({
    this.message,
    this.favourites,
  });

  factory FavouriteProductModel.fromRawJson(String str) => FavouriteProductModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FavouriteProductModel.fromJson(Map<String, dynamic> json) => FavouriteProductModel(
    message: json["message"],
    favourites: json["favourites"] == null ? [] : List<String>.from(json["favourites"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "favourites": favourites == null ? [] : List<dynamic>.from(favourites!.map((x) => x)),
  };
}
