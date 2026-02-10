import 'package:fake_store/services/add_product.dart';
import 'package:fake_store/widgets/custom_textField.dart';
import 'package:fake_store/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});
  static String id = 'AddProductScreen';

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  String title = '';
  String description = '';
  String category = '';
  String image = '';
  double price = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Product'),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            customTextField(
              label: 'Title',
              hint: 'Enter product title',
              icon: Icons.title,
              onChange: (data) {
                title = data;
              },
            ),

            const SizedBox(height: 16),

            customTextField(
              label: 'Category',
              hint: 'Enter category',
              icon: Icons.category,
              onChange: (data) {
                category = data;
              },
            ),

            const SizedBox(height: 16),

            customTextField(
              label: 'Price',
              hint: 'Enter price',
              icon: Icons.attach_money,
              keyboardType: TextInputType.number,
              onChange: (data) {
                price = double.tryParse(data) ?? 0;
              },
            ),

            const SizedBox(height: 16),

            customTextField(
              label: 'Image URL',
              hint: 'Enter image url',
              icon: Icons.image,
              onChange: (data) {
                image = data;
              },
            ),

            const SizedBox(height: 16),

            customTextField(
              label: 'Description',
              hint: 'Enter description',
              icon: Icons.description,
              onChange: (data) {
                description = data;
              },
            ),

            const SizedBox(height: 30),

            CustomButton(
              title: 'Add Product',
              onTap: () async {
                try {
                  await AddProduct().addProduct(
                    title: title,
                    price: price,
                    description: description,
                    image: image,
                    category: category,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Product added successfully')),
                  );

                  Navigator.pop(context);
                } catch (e) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(e.toString())));
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
