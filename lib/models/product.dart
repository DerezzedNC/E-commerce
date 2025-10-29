import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String? description;
  final IconData? icon;
  final Color? iconColor;
  final Color? backgroundColor;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.description,
    this.icon,
    this.iconColor,
    this.backgroundColor,
  });

  Product copyWith({
    String? id,
    String? name,
    double? price,
    String? imageUrl,
    String? description,
    IconData? icon,
    Color? iconColor,
    Color? backgroundColor,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is Product &&
      other.id == id &&
      other.name == name &&
      other.price == price &&
      other.imageUrl == imageUrl &&
      other.description == description &&
      other.icon == icon &&
      other.iconColor == iconColor &&
      other.backgroundColor == backgroundColor;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      name.hashCode ^
      price.hashCode ^
      imageUrl.hashCode ^
      description.hashCode ^
      icon.hashCode ^
      iconColor.hashCode ^
      backgroundColor.hashCode;
  }
}