import 'package:fake_store/models/rating_model.dart';

class ProductModel {
  final int id;
  final double price;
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
      price: double.parse(jsonData['price'].toString()),
      title: jsonData['title'],
      category: jsonData['category'],
      description: jsonData['description'],
      image: jsonData['image'],
      rating: jsonData['rating'] != null
          ? RatingModel.fromJson(jsonData['rating'])
          : RatingModel(rate: 0.0, count: 0),
    );
  }
}
