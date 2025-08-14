import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

//Gunakan StatelessWidget karena tidak ada state/data yang berubah
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Widget Dasar Flutter')),
        body: Padding(
          padding: const EdgeInsets.all(
            16.0,
          ),//Tambhakan padding biar tidak mepet
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Posisi anak ke kriri
            children: [
              // ===== Text Widget ===== //
              Text(
                'Ini adalah Text Widget',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold), //Bold dan ukuran
              ),

              SizedBox(height: 16), // Jarak antar widget
              // ======= Image Local Widget ===== //
              Image.asset(
                'assets/images/Valen.png',// Pastikan file ini ada di folder asset
                width: 100,
                height: 100,
              ),
              Image.network(
                'https://png.pngtree.com/png-clipart/20220909/original/pngtree-logo-pki-partai-komunis-indonesia-lambang-palu-arit-png-image_8523513.png',
                height: 100,
              ),

              SizedBox(height: 16), // Jarak antar widget
    
              // ======= Icon Widget ===== //
              Row(
                children: [
                  Icon(Icons.favorite, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Ini Icon Hati')
                ],
              ),

              SizedBox(height: 16), // Jarak antar widget
              
              // ======= ElevatedButton Widget ===== //
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(onPressed: () {}, child: Text('Elevated')),//
                  TextButton(onPressed: () {}, child: Text('TextButton')),//
                  OutlinedButton(onPressed: () {}, child: Text('Outlined')),//
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}