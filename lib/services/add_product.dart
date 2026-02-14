import 'package:fake_store/constants.dart';
import 'package:fake_store/helper/api.dart';
import 'package:fake_store/models/product_model.dart';

class AddProduct {
  Future<ProductModel> addProduct({
    required String title,
    required String description,
    required double price,
    required String image,
    required String category,
    int? id,
  }) async {
    Map<String, dynamic> data = await Api().post(
      url: '$baseUrl/products',
      body: {
        'title': title,
        'price': price.toString(),
        'description': description,
        'image': image,
        'category': category,
      },
    );
    return ProductModel.fromJson(data);
  }
}
