import 'package:fake_store/services/add_product.dart';
import 'package:fake_store/views/add_product_screen.dart';
import 'package:fake_store/views/cart_screen.dart';
import 'package:fake_store/views/home_screen.dart';
import 'package:fake_store/views/product_details_screen.dart';
import 'package:flutter/material.dart';

class FakeStore extends StatelessWidget {
  const FakeStore({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        HomeScreen.id: (context) => HomeScreen(),
        ProductDetailsScreen.id: (context) => ProductDetailsScreen(),
        AddProductScreen.id:(context)=>AddProductScreen(),
        CartScreen.id:(context)=>CartScreen(),
      },
      initialRoute: HomeScreen.id,
      debugShowCheckedModeBanner: false,
    );
  }
}
