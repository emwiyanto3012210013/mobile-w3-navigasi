import 'package:flutter/material.dart';

void main() => runApp(const Latihan2App());

class Latihan2App extends StatelessWidget {
  const Latihan2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Latihan 2 - Kirim Data',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const DaftarProdukPage(),
    );
  }
}

// ---------- Model Produk ----------
class Produk {
  final String nama;
  final int harga;
  final IconData icon;

  const Produk({
    required this.nama,
    required this.harga,
    required this.icon,
  });

  String get hargaFormat {
    final s = harga.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final posDariBelakang = s.length - i;
      buffer.write(s[i]);
      if (posDariBelakang > 1 && posDariBelakang % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp $buffer';
  }
}

// ---------- Halaman Daftar 3 Produk ----------
class DaftarProdukPage extends StatelessWidget {
  const DaftarProdukPage({super.key});

  static const List<Produk> daftarProduk = [
    Produk(
      nama: 'Keyboard Mechanical',
      harga: 450000,
      icon: Icons.keyboard,
    ),
    Produk(
      nama: 'Mouse Wireless',
      harga: 185000,
      icon: Icons.mouse,
    ),
    Produk(
      nama: 'Headset Gaming',
      harga: 320000,
      icon: Icons.headset,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: daftarProduk.length,
        itemBuilder: (context, index) {
          final produk = daftarProduk[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: Colors.indigo.shade50,
                foregroundColor: Colors.indigo,
                child: Icon(produk.icon),
              ),
              title: Text(
                produk.nama,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(produk.hargaFormat),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailProdukPage(produk: produk),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ---------- Halaman Detail Produk ----------
class DetailProdukPage extends StatelessWidget {
  final Produk produk;

  const DetailProdukPage({
    super.key,
    required this.produk,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(produk.nama),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.indigo.shade50,
                    foregroundColor: Colors.indigo,
                    child: Icon(produk.icon, size: 40),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    produk.nama,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    produk.hargaFormat,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.indigo.shade700,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                    ),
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
