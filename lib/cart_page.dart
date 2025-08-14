// lib/cart_page.dart (kode yang telah diperbarui)

import 'package:flutter/material.dart';
import 'package:flutter_application_3/models/cart_item.dart';
import 'package:flutter_application_3/cart_data.dart'; // Impor file cart_data.dart
import 'package:flutter_application_3/models/product.dart';


class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  // Ganti inisialisasi statis dengan daftar dari CartData
  List<CartItem> get _cartItems => CartData.cartItems;


  // Perbaiki perhitungan total harga agar sesuai dengan model CartItem
  double get _totalPrice {
    return _cartItems.where((item) => item.quantity > 0).fold(
      0,
      (sum, item) {
        // Asumsi 'price' di model CartItem adalah String, ubah ke double
        final price = double.tryParse(item.price.replaceAll('\$', '')) ?? 0;
        return sum + (price * item.quantity);
      },
    );
  }

  // Metode untuk menghapus item dari keranjang
  void _removeItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  // Metode untuk mengubah jumlah item
  void _updateQuantity(int index, int change) {
    setState(() {
      if (_cartItems[index].quantity + change > 0) {
        _cartItems[index].quantity += change;
      } else {
        // Hapus item jika kuantitasnya menjadi 0 atau kurang
        _removeItem(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _cartItems.isEmpty
                ? const Center(
                    child: Text('Keranjang Anda kosong.', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  )
                : ListView.builder(
                    itemCount: _cartItems.length,
                    itemBuilder: (context, index) {
                      final item = _cartItems[index];
                      return ListTile(
                        // Gunakan model CartItem
                        leading: Image.asset(
                          item.image,
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Size: ${item.size}',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            Text(
                              item.price, // Asumsi format sudah benar, e.g., "\$106.47"
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => _updateQuantity(index, -1),
                              icon: const Icon(Icons.remove_circle_outline, size: 24,),
                            ),
                            Text(item.quantity.toString()),
                            IconButton(
                              onPressed: () => _updateQuantity(index, 1),
                              icon: const Icon(Icons.add_box, color: Colors.green, size: 24,),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          // Bagian Card untuk Total Harga
          if (_cartItems.isNotEmpty) // Tampilkan hanya jika keranjang tidak kosong
            Card(
              margin: const EdgeInsets.all(16),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Subtotal', style: TextStyle(color: Colors.grey)),
                        Text('\$${_totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Shipping', style: TextStyle(color: Colors.grey)),
                        Text('\$5.99', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('\$${(_totalPrice + 5.99).toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        onPressed: () {},
                        child: const Text('Checkout', style: TextStyle(fontSize: 16, color: Colors.white)),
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