import 'package:flutter_nti/feature/home/data/model/rating_model.dart';

class ProductModel {
  final int id;
  final String title;
  final num price;
  final String description;
  final String category;
  final String image;
  final RatingModel rating;
  final bool isFavorite;
  final bool isCart;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
    required this.isFavorite,
    required this.isCart,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "price": price,
      "description": description,
      "category": category,
      "image": image,
      "rating": rating.toMap(), 
      "isFavorite": isFavorite,
      "isCart": isCart,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map["id"],
      title: map["title"],
      price: map["price"],
      description: map["description"],
      category: map["category"],
      image: map["image"],
      rating: RatingModel.fromMap(map["rating"]),
      isFavorite: map["isFavorite"] ?? false,
      isCart: map["isCart"] ?? false,
    );
  }
}
