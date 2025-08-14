import 'package:flutter/material.dart';

void main () {
  runApp(
    const MaterialApp(
      home: HomeScreen(), // Menentukan halaman awal aplikasi adalah HomeScreen
    ),
  );
}

// Halaman Pertama (HomeScreen) - menggunakan Stateless Widget
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key}); // Construktor HomeScreen dengan super.key

  @override
Widget build(BuildContext context) {
  return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'), // Menampilkan judul di appbar
        backgroundColor: 
            Colors.blueAccent, // Memberi warna biru aksen di AppBar
      ),
      body: Center(
        // Center untuk memposisikan child di tengah layar
        child: ElevatedButton(
          // ElevatedButton adalah tombol dengan efek mengangkat
          child: const Text('Pergi ke Halama Kedua'),
          onPressed: () {
            // Menggunkan Navigator.push untuk berpindah halaman
            Navigator.push(
              context,
              MaterialPageRoute(
              // MaterialPageRoute membuat transisi halaman dengan gaya Material
              builder: (context) => const SecondSrceen(),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Halaman Kedua (SecondScreen) - menggunakan Statelesswidget
class SecondSrceen extends StatelessWidget {
  const SecondSrceen({super.key}); // Constructor SecondScreen dengan super.key

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // SCaffold sebagai kerangka dasar halaman kedua
      appBar: AppBar(
        title: const Text('Halaman Kedua'), // Menampilkan Judul di AppBar
        backgroundColor: 
            Colors.greenAccent, // Memberi warna hijau aksen di AppBar
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Kembali ke Halaman Utama'),// Teks Tombol
          onPressed: () {
            //Fungsi yang dijalankan saat tombol ditekan
            Navigator.pop(context); //Kembali ke halaman sebelumnya
          },
        ),
      ),
    );
  }
}