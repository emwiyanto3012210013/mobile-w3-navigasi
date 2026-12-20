import 'package:flutter/material.dart';

void main() => runApp(const BonusBottomNavApp());

class BonusBottomNavApp extends StatelessWidget {
  const BonusBottomNavApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bonus - BottomNavigationBar',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HalamanBottomNav(),
    );
  }
}

class HalamanBottomNav extends StatefulWidget {
  const HalamanBottomNav({super.key});

  @override
  State<HalamanBottomNav> createState() => _HalamanBottomNavState();
}

class _HalamanBottomNavState extends State<HalamanBottomNav> {
  int _index = 0;

  static const List<String> _judul = ['Beranda', 'Cari', 'Profil'];

  static const List<Widget> _halaman = [
    _TabKonten(
      icon: Icons.home_rounded,
      judul: 'Halaman Beranda',
      deskripsi: 'Selamat datang di tab Beranda aplikasi Pemrograman Mobile.',
    ),
    _TabKonten(
      icon: Icons.search_rounded,
      judul: 'Halaman Cari',
      deskripsi: 'Cari materi, produk, atau informasi perkuliahan di sini.',
    ),
    _TabKonten(
      icon: Icons.person_rounded,
      judul: 'Halaman Profil',
      deskripsi: 'Em Sandi Satu Wiyanto\nNIM 3012210013 · Informatika UISI',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_judul[_index]),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: _halaman[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Colors.indigo,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Cari',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class _TabKonten extends StatelessWidget {
  final IconData icon;
  final String judul;
  final String deskripsi;

  const _TabKonten({
    required this.icon,
    required this.judul,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.indigo.shade50,
              foregroundColor: Colors.indigo,
              child: Icon(icon, size: 42),
            ),
            const SizedBox(height: 16),
            Text(
              judul,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              deskripsi,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
