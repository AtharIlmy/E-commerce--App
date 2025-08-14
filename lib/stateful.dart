import 'package:flutter/material.dart';

// Contoh StatefulWidget sederhana
class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState(); // Membuat objek State
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0; // State yang dapat berubah

  void _incrementCounter() {
    setState(() {
      // Metode setState() memberitahu Flutter untuk membangun ulang widget
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Counter App'),
        ),
        body: Center(
          child: Text(
            'Counter: $_counter',
            style: const TextStyle(fontSize: 28),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _incrementCounter,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

void main() {
  runApp(const CounterApp());
}
