import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String name;
  final String shoes;
  final IconData icon; // Menggunakan String untuk path gambar
  final Color color;

  const CategoryCard({
    super.key,
    required this.name,
    required this.shoes,
    required this.icon, // Menggunakan parameter 'image'
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      decoration: BoxDecoration(
        color: Colors.white, // Latar belakang putih
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(25),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// product_card.dart (tidak ada perubahan)
// best_seller_card.dart (tidak ada perubahan)