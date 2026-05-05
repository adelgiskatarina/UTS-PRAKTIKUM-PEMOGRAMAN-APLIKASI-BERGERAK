import 'package:flutter/material.dart';

// Import semua halaman yang telah dibuat
import 'counter_page.dart';
import 'widget_bertingkat_page.dart';
import 'user_input_page.dart';
import 'dynamic_list_page.dart';
import 'navigasi_sederhana_page.dart';
import 'grid_view_page.dart';
import 'about_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Daftar menu sesuai urutan spesifikasi UTS
  final List<String> _proyek = [
    'Counter',
    'Widget Bertingkat',
    'User Input Example',
    'Dynamic List Example',
    'Navigasi Sederhana',
    'Grid View',
    'Tentang Saya',
  ];

  // Set untuk menyimpan indeks tombol yang sudah diklik
  final Set<int> _sudahDiklik = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MyPorto"), // Judul AppBar sesuai gambar
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Cek hasil karyaku disini:", // Teks ini tidak menggunakan FontWeight.bold
              style: TextStyle(fontSize: 20), 
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _proyek.length,
                itemBuilder: (context, index) {
                  final bool diklik = _sudahDiklik.contains(index);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // Warna tombol sesuai status klik
                        backgroundColor: diklik ? Colors.indigo[100] : Colors.grey[200],
                        foregroundColor: Colors.indigo,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        elevation: 0,
                      ),
                      onPressed: () {
                        setState(() {
                          _sudahDiklik.add(index);
                        });

                        // Logika Navigasi
                        if (_proyek[index] == 'Counter') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const CounterPage()));
                        } else if (_proyek[index] == 'Widget Bertingkat') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const WidgetBertingkatPage()));
                        } else if (_proyek[index] == 'User Input Example') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const UserInputPage()));
                        } else if (_proyek[index] == 'Dynamic List Example') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const DynamicListPage()));
                        } else if (_proyek[index] == 'Navigasi Sederhana') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const NavigasiSederhanaPage()));
                        } else if (_proyek[index] == 'Grid View') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const GridViewPage()));
                        } else if (_proyek[index] == 'Tentang Saya') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutPage()));
                        }
                      },
                      child: Text(
                        _proyek[index],
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}