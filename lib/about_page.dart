import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tentang Saya"),
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey,
             backgroundImage: AssetImage('assets/profil.jpg'),
            ),
            const SizedBox(height: 20),
            const Text("NPM: [20242320049]", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text("Nama: [Adel Giskatarina]", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const Text("Hallo, saya adalah Mahasiswa Sistem Informasi di Universitas Kebangsaan Republik Indonesia ", style: TextStyle(fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}