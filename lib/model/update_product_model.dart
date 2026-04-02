import 'dart:convert';

class UpdateProductsModel {
  String? message;
  Product? product;

  UpdateProductsModel({
    this.message,
    this.product,
  });

  factory UpdateProductsModel.fromRawJson(String str) => UpdateProductsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdateProductsModel.fromJson(Map<String, dynamic> json) => UpdateProductsModel(
    message: json["message"],
    product: json["product"] == null ? null : Product.fromJson(json["product"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "product": product?.toJson(),
  };
}

class Product {
  String? id;
  String? shoeName;
  String? shoeBrand;
  String? shoeColor;
  String? image;
  int? price;
  List<Size>? sizes;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Product({
    this.id,
    this.shoeName,
    this.shoeBrand,
    this.shoeColor,
    this.image,
    this.price,
    this.sizes,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["_id"],
    shoeName: json["shoeName"],
    shoeBrand: json["shoeBrand"],
    shoeColor: json["shoeColor"],
    image: json["image"],
    price: json["price"],
    sizes: json["sizes"] == null ? [] : List<Size>.from(json["sizes"]!.map((x) => Size.fromJson(x))),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "shoeName": shoeName,
    "shoeBrand": shoeBrand,
    "shoeColor": shoeColor,
    "image": image,
    "price": price,
    "sizes": sizes == null ? [] : List<dynamic>.from(sizes!.map((x) => x.toJson())),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

class Size {
  String? country;
  List<int>? values;
  String? id;

  Size({
    this.country,
    this.values,
    this.id,
  });

  factory Size.fromRawJson(String str) => Size.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Size.fromJson(Map<String, dynamic> json) => Size(
    country: json["country"],
    values: json["values"] == null ? [] : List<int>.from(json["values"]!.map((x) => x)),
    id: json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "country": country,
    "values": values == null ? [] : List<dynamic>.from(values!.map((x) => x)),
    "_id": id,
  };
}
