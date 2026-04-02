
class DeleteProductModel {

  String? id;
  String? name;
  String? brand;
  int? price;
  String? image;

  DeleteProductModel({
    this.id,
    this.name,
    this.brand,
    this.price,
    this.image,
  });

  factory DeleteProductModel.fromJson(
      Map<String, dynamic> json) {

    return DeleteProductModel(
      id: json["_id"], // IMPORTANT
      name: json["name"],
      brand: json["brand"],
      price: json["price"],
      image: json["image"],
    );

  }

}