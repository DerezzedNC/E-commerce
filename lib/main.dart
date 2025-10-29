import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'providers/cart_provider.dart';
import 'ui/templates/home_template.dart';
import 'ui/templates/cart_template.dart';
import 'ui/molecules/product_card.dart';
import 'ui/organisms/shopping_cart_list.dart';
import 'models/product.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tienda Atómica',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePageWithProvider(),
      routes: {
        '/cart': (context) => const CartPageWithProvider(),
      },
    );
  }
}

// Datos de productos con iconos profesionales
const List<Product> mockProducts = [
  Product(
    id: '1',
    name: 'Laptop Increíble',
    price: 1200.00,
    imageUrl: '',
    description: 'Una laptop potente para trabajar y jugar',
    icon: Icons.laptop_mac,
    iconColor: Colors.white,
    backgroundColor: Color(0xFF2196F3), // Azul
  ),
  Product(
    id: '2',
    name: 'Teléfono Fantástico',
    price: 800.00,
    imageUrl: '',
    description: 'El teléfono más avanzado del mercado',
    icon: Icons.smartphone,
    iconColor: Colors.white,
    backgroundColor: Color(0xFF4CAF50), // Verde
  ),
  Product(
    id: '3',
    name: 'Audífonos Pro',
    price: 250.00,
    imageUrl: '',
    description: 'Sonido de calidad profesional',
    icon: Icons.headphones,
    iconColor: Colors.white,
    backgroundColor: Color(0xFFFF9800), // Naranja
  ),
  Product(
    id: '4',
    name: 'Teclado Mecánico',
    price: 150.00,
    imageUrl: '',
    description: 'Teclado mecánico para gamers',
    icon: Icons.keyboard,
    iconColor: Colors.white,
    backgroundColor: Color(0xFF9C27B0), // Púrpura
  ),
  Product(
    id: '5',
    name: 'Monitor 4K',
    price: 400.00,
    imageUrl: '',
    description: 'Monitor 4K de alta resolución',
    icon: Icons.monitor,
    iconColor: Colors.white,
    backgroundColor: Color(0xFFE91E63), // Rosa
  ),
  Product(
    id: '6',
    name: 'Mouse Gaming',
    price: 80.00,
    imageUrl: '',
    description: 'Mouse gaming de alta precisión',
    icon: Icons.mouse,
    iconColor: Colors.white,
    backgroundColor: Color(0xFF607D8B), // Azul gris
  ),
  Product(
    id: '7',
    name: 'Cámara Digital',
    price: 650.00,
    imageUrl: '',
    description: 'Cámara profesional para fotografía',
    icon: Icons.camera_alt,
    iconColor: Colors.white,
    backgroundColor: Color(0xFF795548), // Marrón
  ),
  Product(
    id: '8',
    name: 'Tablet Pro',
    price: 550.00,
    imageUrl: '',
    description: 'Tablet para productividad y entretenimiento',
    icon: Icons.tablet_mac,
    iconColor: Colors.white,
    backgroundColor: Color(0xFF009688), // Teal
  ),
  Product(
    id: '9',
    name: 'Smartwatch',
    price: 300.00,
    imageUrl: '',
    description: 'Reloj inteligente con múltiples funciones',
    icon: Icons.watch,
    iconColor: Colors.white,
    backgroundColor: Color(0xFF3F51B5), // Índigo
  ),
  Product(
    id: '10',
    name: 'Altavoz Bluetooth',
    price: 120.00,
    imageUrl: '',
    description: 'Sonido potente y portátil',
    icon: Icons.speaker,
    iconColor: Colors.white,
    backgroundColor: Color(0xFFFF5722), // Naranja profundo
  ),
];

class ProductGridWithProvider extends StatelessWidget {
  final List<Product> products;
  
  const ProductGridWithProvider({Key? key, required this.products}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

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
            cart.addItem(product);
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

class HomePageWithProvider extends StatelessWidget {
  const HomePageWithProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return HomeTemplate(
          productGrid: ProductGridWithProvider(products: mockProducts),
          cartItemCount: cart.totalQuantity,
          onCartTap: () {
            Navigator.pushNamed(context, '/cart');
          },
        );
      },
    );
  }
}

class CartPageWithProvider extends StatelessWidget {
  const CartPageWithProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return CartTemplate(
          cartList: ShoppingCartList(
            items: cart.itemsList,
            onIncrease: (productId) {
              final product = cart.items[productId]?.product;
              if (product != null) {
                cart.addItem(product);
              }
            },
            onDecrease: (productId) {
              cart.removeSingleItem(productId);
            },
            onRemove: (productId) {
              cart.removeItem(productId);
            },
          ),
          totalAmount: cart.totalAmount,
          hasItems: cart.itemCount > 0,
          onCheckout: () {
            _showCheckoutDialog(context);
          },
          onClearCart: () {
            cart.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Carrito vaciado')),
            );
          },
        );
      },
    );
  }

  void _showCheckoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Checkout'),
        content: const Text('Funcionalidad de checkout en desarrollo...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
