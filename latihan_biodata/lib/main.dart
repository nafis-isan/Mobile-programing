import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biodataku',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 36, 115, 20)),
        useMaterial3: true,
      ),
      home: const BiodataPage(),
    );
  }
}

class BiodataPage extends StatelessWidget {
  const BiodataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: const Text("Biodataku"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Foto Profil
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage("assets/profil.jpg"),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    "Nafis Ikhsan",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  const Divider(),

                  const ListTile(
                    leading: Icon(Icons.cake, color: Colors.pink),
                    title: Text("Umur: 16 Tahun"),
                  ),
                  const ListTile(
                    leading: Icon(Icons.home, color: Colors.deepOrange),
                    title: Text("Alamat: Jl. Cipanas Komplek Istana Sabda Alam Blok A-4"),
                  ),
                  const ListTile(
                    leading: Icon(Icons.favorite, color: Colors.red),
                    title: Text("Hobi: Menggambar & Membaca Novel"),
                  ),
                  const ListTile(
                    leading: Icon(Icons.star, color: Colors.amber),
                    title: Text("Cita-cita: Desainer / Animator"),
                  ),
                  const ListTile(
                    leading: Icon(Icons.school, color: Colors.indigo),
                    title: Text("Sekolah: SMKN 1 Garut"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
