import 'package:flutter/material.dart';
import 'package:flutter_application_3/routing.dart';

void main() {
  runApp(
    const MaterialApp(
      home: HomeScreen(), // Menentukan HomeScreen sebgai halaman awal
    ),
  );
}

// Hlaman pertama (HomeScreen) - Mengirim data
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Struktur dasar layout halaman
      appBar: AppBar(
        title: const Text('Halaman Utama (Kirim Data)'), // Judul app bar
        backgroundColor: Colors.blueAccent, // warna latar app bar
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Pergi ke Halaman Detail Buku'), // Teks tombol
          onPressed: () {
            // Fungsi saat tombol di tekan
            String bookTitle = "The Hobbit"; 
            String authorName =
                "J.R.R. Tolkien"; // Variabel berisi nama penulis
          },
        )
      ),
    );
  }
}