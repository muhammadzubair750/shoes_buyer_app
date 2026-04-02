import 'dart:convert';

class GetAllProductsModel {
  String? message;
  int? totalProducts;
  int? currentPage;
  int? totalPages;
  List<Product>? products;

  GetAllProductsModel({
    this.message,
    this.totalProducts,
    this.currentPage,
    this.totalPages,
    this.products,
  });

  factory GetAllProductsModel.fromRawJson(String str) =>
      GetAllProductsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetAllProductsModel.fromJson(Map<String, dynamic> json) =>
      GetAllProductsModel(
        message: json["message"],
        totalProducts: json["totalProducts"],
        currentPage: json["currentPage"],
        totalPages: json["totalPages"],
        products: json["products"] == null
            ? []
            : List<Product>.from(
            (json["products"] as List)
                .map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "message": message,
    "totalProducts": totalProducts,
    "currentPage": currentPage,
    "totalPages": totalPages,
    "products": products == null
        ? []
        : List<dynamic>.from(products!.map((x) => x.toJson())),
  };
}

class Product {
  String? id;
  String? shoeName;
  String? shoeBrand;
  ShoeColor? shoeColor;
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

  factory Product.fromRawJson(String str) =>
      Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["_id"],
    shoeName: json["shoeName"],
    shoeBrand: json["shoeBrand"],
    shoeColor: shoeColorValues.map[json["shoeColor"]],
    image: json["image"],
    price: json["price"],
    sizes: json["sizes"] == null
        ? []
        : List<Size>.from(
        (json["sizes"] as List)
            .map((x) => Size.fromJson(x))),
    createdAt: json["createdAt"] == null
        ? null
        : DateTime.tryParse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null
        ? null
        : DateTime.tryParse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "shoeName": shoeName,
    "shoeBrand": shoeBrand,
    "shoeColor": shoeColorValues.reverse[shoeColor],
    "image": image,
    "price": price,
    "sizes": sizes == null
        ? []
        : List<dynamic>.from(sizes!.map((x) => x.toJson())),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

enum ShoeColor { BLACK, RED, THE_0_XFFFFFF }

final shoeColorValues = EnumValues({
  "Black": ShoeColor.BLACK,
  "red": ShoeColor.RED,
  "0XFFFFFF": ShoeColor.THE_0_XFFFFFF,
});

class Size {
  Country? country;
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
    country: countryValues.map[json["country"]],
    values: json["values"] == null
        ? []
        : List<int>.from(json["values"].map((x) => x)),
    id: json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "country": countryValues.reverse[country],
    "values": values == null ? [] : List<dynamic>.from(values!.map((x) => x)),
    "_id": id,
  };
}

enum Country { EU, UK, US }

final countryValues = EnumValues({
  "EU": Country.EU,
  "UK": Country.UK,
  "US": Country.US,
});

class EnumValues<T> {
  final Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}