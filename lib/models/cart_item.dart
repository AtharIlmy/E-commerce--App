import 'package:flutter/material.dart';
import 'package:flutter_application_3/models/product.dart';

// lib/models/cart_item.dart

class CartItem {
  final String name;
  final String price;
  final String image;
  final String size;
  int quantity;

  CartItem({
    required this.name,
    required this.price,
    required this.image,
    required this.size,
    this.quantity = 1,
  });
}