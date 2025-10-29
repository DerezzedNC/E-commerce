import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../organisms/product_grid.dart';
import '../templates/home_template.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  // Datos falsos (Mock Data)
  static const List<Product> _products = [
    Product(
      id: '1',
      name: 'Laptop Increíble',
      price: 1200.00,
      imageUrl: 'https://via.placeholder.com/300x200/2196F3/FFFFFF?text=Laptop',
      description: 'Una laptop potente para trabajar y jugar',
    ),
    Product(
      id: '2',
      name: 'Teléfono Fantástico',
      price: 800.00,
      imageUrl: 'https://via.placeholder.com/300x200/4CAF50/FFFFFF?text=Phone',
      description: 'El teléfono más avanzado del mercado',
    ),
    Product(
      id: '3',
      name: 'Audífonos Pro',
      price: 250.00,
      imageUrl: 'https://via.placeholder.com/300x200/FF9800/FFFFFF?text=Headphones',
      description: 'Sonido de calidad profesional',
    ),
    Product(
      id: '4',
      name: 'Teclado Mecánico',
      price: 150.00,
      imageUrl: 'https://via.placeholder.com/300x200/9C27B0/FFFFFF?text=Keyboard',
      description: 'Teclado mecánico para gamers',
    ),
    Product(
      id: '5',
      name: 'Monitor 4K',
      price: 400.00,
      imageUrl: 'https://via.placeholder.com/300x200/F44336/FFFFFF?text=Monitor',
      description: 'Monitor 4K de alta resolución',
    ),
    Product(
      id: '6',
      name: 'Mouse Gaming',
      price: 80.00,
      imageUrl: 'https://via.placeholder.com/300x200/607D8B/FFFFFF?text=Mouse',
      description: 'Mouse gaming de alta precisión',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return HomeTemplate(
      productGrid: ProductGrid(products: _products),
      cartItemCount: 0, // Esto se actualizará con Provider
      onCartTap: () {
        Navigator.pushNamed(context, '/cart');
      },
    );
  }
}