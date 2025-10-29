import 'package:flutter/material.dart';
import '../molecules/cart_item_row.dart';
import '../../providers/cart_provider.dart';

class ShoppingCartList extends StatelessWidget {
  final List<CartItem> items;
  final Function(String) onIncrease;
  final Function(String) onDecrease;
  final Function(String) onRemove;

  const ShoppingCartList({
    Key? key,
    required this.items,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 80,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'Tu carrito está vacío',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final cartItem = items[index];
        return CartItemRow(
          cartItem: cartItem,
          onIncrease: () => onIncrease(cartItem.product.id),
          onDecrease: () => onDecrease(cartItem.product.id),
          onRemove: () => onRemove(cartItem.product.id),
        );
      },
    );
  }
}