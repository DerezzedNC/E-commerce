import 'package:flutter/material.dart';
import '../../providers/cart_provider.dart';
import '../organisms/shopping_cart_list.dart';
import '../templates/cart_template.dart';

class CartPage extends StatelessWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Datos de ejemplo - en la implementación real usarías Provider
    final List<CartItem> mockItems = []; // Vacío por ahora
    final double mockTotal = 0.0;

    return CartTemplate(
      cartList: ShoppingCartList(
        items: mockItems,
        onIncrease: (productId) {
          // Lógica para incrementar cantidad
        },
        onDecrease: (productId) {
          // Lógica para decrementar cantidad
        },
        onRemove: (productId) {
          // Lógica para remover item
        },
      ),
      totalAmount: mockTotal,
      hasItems: mockItems.isNotEmpty,
      onCheckout: () {
        _showCheckoutDialog(context);
      },
      onClearCart: () {
        // Lógica para vaciar carrito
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