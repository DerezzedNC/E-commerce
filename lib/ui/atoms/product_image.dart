import 'package:flutter/material.dart';
import 'product_icon.dart';

class ProductImage extends StatelessWidget {
  final String? imageUrl;
  final IconData? icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final bool useIconOnly;
  
  const ProductImage({
    Key? key,
    this.imageUrl,
    this.icon,
    this.iconColor,
    this.backgroundColor,
    this.useIconOnly = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Si se especifica usar solo icono o no hay URL de imagen
    if (useIconOnly || imageUrl == null || imageUrl!.isEmpty) {
      return ProductIcon(
        icon: icon ?? Icons.inventory_2,
        iconColor: iconColor,
        backgroundColor: backgroundColor,
      );
    }

    // Intentar cargar imagen con fallback a icono
    return Image.network(
      imageUrl!,
      height: 120,
      width: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          height: 120,
          width: double.infinity,
          color: backgroundColor ?? Colors.grey[200],
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        // Mostrar icono cuando falla la carga de imagen
        return ProductIcon(
          icon: icon ?? Icons.inventory_2,
          iconColor: iconColor,
          backgroundColor: backgroundColor,
        );
      },
    );
  }
}