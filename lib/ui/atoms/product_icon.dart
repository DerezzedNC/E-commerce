import 'package:flutter/material.dart';

class ProductIcon extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final double size;
  
  const ProductIcon({
    Key? key,
    required this.icon,
    this.iconColor,
    this.backgroundColor,
    this.size = 60,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Icon(
          icon,
          size: size,
          color: iconColor ?? Colors.grey[700],
        ),
      ),
    );
  }
}