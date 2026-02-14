import 'package:fake_store/constants.dart';
import 'package:fake_store/helper/api.dart';
import 'package:fake_store/models/product_model.dart';  

class GetAllProductsService {
  Future<List<ProductModel>> getAllProducts() async {
    var data = await Api().get(url: '$baseUrl/products');

    List<ProductModel> productsList = [];
    for (int i = 0; i < data.length; i++) {
      productsList.add(ProductModel.fromJson(data[i]));
    }
    return productsList;
  }
}
