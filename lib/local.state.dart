import 'package:flutter/material.dart';
import 'package:flutter_application_3/gesturedetector.dart';

void main() {
  runApp(MyApp());
}

// Membuat class MyApp yang merupakan StatelessWidget (tidak memiliki state yang)
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // build() memgembailakn MaterialApp sebagai root widget aplikas
    return MaterialApp(
      home: StateExample(), // Menentukan halaman pertama yaitu StateExample
    );
  }
}

// Membuat class stateExample yang merupakan StatefulWidget
// karena akan mengengolah state locak yang berubah (misalnya teks)
class StateExample extends StatefulWidget {
  @override
  _StateExampleState createState() => _StateExampleState(); // Membuat state untuk StateExample
}

class _StateExampleState extends State<StateExample> {
  // Membuat variabel String untuk menympan teks yang akan ditampilkan
  String _message = 
    'Halo, Dunia!';// State awal saat aplikasi pertama dijalankan

    @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text('State Local Simple'), // Judul AppBar
      ),
      body: Center(
        // untuk menempatkan child di tengah layar
        child: Column(
          mainAxisAlignment: 
              MainAxisAlignment.center, // posisi children di tengah vertikal
          children: [
            Text(
              _message, //Menampilkan teks dari variable message
              style: TextStyle(fontSize: 24), // untukan font
            ),
            SizedBox(height: 20), // Memberikan jarak virtual sebesar 20px
            ElevatedButton(
              onPressed: () {
                //callback yang dijalankan saat button ditekan
                setState(() {
                  //State digunakan untuk memperbarui state dan memberitahu flutter agar UI di-rebuild
                  _message =
                  'Tombol ditekan!'; // Mengubah nilai _message menjadi string baru
                });
              },
              child: Text('Ubah Teks'), // Teks yang akan ditampilkan pada button
            ),
          ],
        ),
      ),
    );
  }
}