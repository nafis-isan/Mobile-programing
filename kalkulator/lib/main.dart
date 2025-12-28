import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController _controllerA = TextEditingController();
  final TextEditingController _controllerB = TextEditingController();
  double _hasil = 0;

  void _hitung(String operasi) {
    setState(() {
      double a = double.tryParse(_controllerA.text) ?? 0;
      double b = double.tryParse(_controllerB.text) ?? 0;

      switch (operasi) {
        case '+':
          _hasil = a + b;
          break;
        case '-':
          _hasil = a - b;
          break;
        case '×':
          _hasil = a * b;
          break;
        case '÷':
          if (b != 0) {
            _hasil = a / b;
          } else {
            _hasil = double.nan;
          }
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: Text("Kalkulator Sederhana")),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _controllerA,
                decoration: InputDecoration(labelText: "Angka A"),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: _controllerB,
                decoration: InputDecoration(labelText: "Angka B"),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),
              Wrap(
                spacing: 10,
                children: [
                  ElevatedButton(
                    onPressed: () => _hitung('+'),
                    child: Text("tambah"),
                  ),
                  ElevatedButton(
                    onPressed: () => _hitung('-'),
                    child: Text("kurang"),
                  ),
                  ElevatedButton(
                    onPressed: () => _hitung('×'),
                    child: Text("kali"),
                  ),
                  ElevatedButton(
                    onPressed: () => _hitung('÷'),
                    child: Text("bagi"),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                "Hasil: ${_hasil.isNaN ? 'Tidak bisa dibagi 0' : _hasil.toString()}",
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
