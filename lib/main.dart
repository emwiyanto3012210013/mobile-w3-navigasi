import 'package:flutter/material.dart';

import 'bonus_bottom_nav.dart';
import 'latihan1_push_pop.dart';
import 'latihan2_kirim_data.dart';
import 'latihan3_named_routes.dart';

void main() => runApp(const TugasWeek3App());

class TugasWeek3App extends StatelessWidget {
  const TugasWeek3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Latihan Mandiri Pertemuan 3',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MenuUtamaWeek3(),
        '/detail': (context) => const DetailNamedRoute(),
        '/setelan': (context) => const SetelanNamedRoute(),
      },
    );
  }
}

class MenuUtamaWeek3 extends StatelessWidget {
  const MenuUtamaWeek3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 3 · Navigasi & Routing'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _MenuCard(
            icon: Icons.swap_horiz,
            judul: 'Latihan 1 · push & pop',
            subjudul: 'Dua halaman (Beranda dan Tentang) saling berpindah',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BerandaLatihan1()),
            ),
          ),
          _MenuCard(
            icon: Icons.shopping_bag_outlined,
            judul: 'Latihan 2 · Kirim data',
            subjudul: 'Daftar 3 produk menuju detail nama dan harga',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DaftarProdukPage()),
            ),
          ),
          _MenuCard(
            icon: Icons.alt_route,
            judul: 'Latihan 3 · Named routes',
            subjudul: '3 halaman dengan named routes & kirim satu argumen',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BerandaNamedRoute()),
            ),
          ),
          _MenuCard(
            icon: Icons.view_carousel_outlined,
            judul: 'Bonus · BottomNavigationBar',
            subjudul: '3 tab (Beranda, Cari, Profil) dengan navigasi bawah',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HalamanBottomNav()),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String judul;
  final String subjudul;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.judul,
    required this.subjudul,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.indigo.shade50,
          foregroundColor: Colors.indigo,
          child: Icon(icon),
        ),
        title: Text(judul, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subjudul),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
