import 'package:fake_store/models/rating_model.dart';

class ProductModel {
  final int id;
  final int price;
  final String title;
  final String description;
  final String image;
  final String category;
  final RatingModel rating;
  ProductModel({
    required this.id,
    required this.price,
    required this.title,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
  });

  factory ProductModel.fromJson(jsonData) {
    return ProductModel(
      id: jsonData['id'],
      price: jsonData['price'],
      title: jsonData['title'],
      category: jsonData['category'],
      description: jsonData['description'],
      image: jsonData['image'],
      rating: RatingModel.fromJson(jsonData['rating']),
    );
  }
}
