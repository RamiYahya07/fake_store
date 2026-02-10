import 'package:fake_store/models/product_model.dart';
import 'package:fake_store/widgets/custom_textField.dart';
import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});
  static String id = 'ProductDetailsScreen';

  @override
  Widget build(BuildContext context) {
    final ProductModel product = ModalRoute.of(context)!.settings.arguments as ProductModel;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Product Details'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Image.network(product.image, fit: BoxFit.contain),
          ),
          const SizedBox(height: 24),
          customTextField(
            hint: product.title,
            icon: Icons.title,
            readOnly: true,
          ),
          const SizedBox(height: 16),
          customTextField(
            hint: product.category,
            icon: Icons.category,
            readOnly: true,
          ),
          const SizedBox(height: 16),
          customTextField(
            hint: '\$${product.price}',
            icon: Icons.attach_money,
            readOnly: true,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          customTextField(
            hint: product.description,
            icon: Icons.description,
            readOnly: true,
          ),
        ],
      ),
    );
  }
}
