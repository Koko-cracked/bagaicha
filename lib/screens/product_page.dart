import 'package:flutter/material.dart';
import '../models/product.dart';
import '../styles/app_styles.dart';
import '../widgets/product_card.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ProductPage extends StatefulWidget {
  final Product product; // take product as input

  const ProductPage({super.key, required this.product});

  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  int quantity = 1;

  void _incrementQuantity() => setState(() => quantity++);
  void _decrementQuantity() => setState(() {
    if (quantity > 1) quantity--;
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(widget.product.name)));
  }
}
