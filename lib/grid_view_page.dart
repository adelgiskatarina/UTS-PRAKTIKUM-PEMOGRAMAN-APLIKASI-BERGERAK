import 'package:flutter/material.dart';

class GridViewPage extends StatelessWidget {
  const GridViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data komponen sesuai gambar: Pantai, Gunung, Budaya, Kuliner
    final List<Map<String, dynamic>> menuItems = [
      {'title': 'Pantai', 'icon': Icons.wb_sunny_outlined},
      {'title': 'Gunung', 'icon': Icons.terrain_outlined},
      {'title': 'Budaya', 'icon': Icons.account_balance_outlined},
      {'title': 'Kuliner', 'icon': Icons.restaurant_menu_outlined},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Beranda"), // Judul sesuai gambar
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          // Format 2 kolom sesuai instruksi di gambar
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            crossAxisSpacing: 15, // Jarak antar kolom
            mainAxisSpacing: 15,  // Jarak antar baris
          ),
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.blue, // Warna latar belakang biru sesuai gambar
                borderRadius: BorderRadius.circular(5),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    menuItems[index]['icon'],
                    size: 40,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    menuItems[index]['title'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}