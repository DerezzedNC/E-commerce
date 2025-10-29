import 'package:flutter/material.dart';
import '../atoms/product_title.dart';
import '../atoms/product_price.dart';
import '../atoms/product_image.dart';
import '../../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onAddToCart;

  const ProductCard({
    Key? key,
    required this.product,
    required this.onAddToCart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            child: ProductImage(
              imageUrl: product.imageUrl,
              icon: product.icon,
              iconColor: product.iconColor,
              backgroundColor: product.backgroundColor,
              useIconOnly: true, // Usar solo iconos para consistencia
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductTitle(title: product.name),
                  const SizedBox(height: 4),
                  ProductPrice(price: product.price),
                  const Spacer(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      icon: const Icon(Icons.add_shopping_cart),
                      onPressed: onAddToCart,
                      color: Theme.of(context).primaryColor,
                      tooltip: 'Añadir al carrito',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}