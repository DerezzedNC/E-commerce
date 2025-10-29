import 'package:flutter/material.dart';
import '../molecules/product_card.dart';
import '../../models/product.dart';

class ProductGrid extends StatelessWidget {
  final List<Product> products;
  
  const ProductGrid({Key? key, required this.products}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
        childAspectRatio: 0.7,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          onAddToCart: () {
            // Esta funcionalidad se maneja desde el nivel superior con Provider
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${product.name} añadido al carrito!'),
                duration: const Duration(seconds: 2),
                action: SnackBarAction(
                  label: 'Ver carrito',
                  onPressed: () {
                    Navigator.pushNamed(context, '/cart');
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}