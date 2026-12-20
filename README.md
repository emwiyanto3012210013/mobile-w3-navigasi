# Tugas Latihan Mandiri Pertemuan 3 (Navigasi & Routing)

Repository ini berisi hasil pengerjaan **Tugas Latihan Mandiri Pertemuan 3 (Navigasi & Routing di Flutter)** mata kuliah **Pemrograman Mobile** (Departemen Informatika, UISI).

- **Nama**: Em Sandi Satu Wiyanto
- **NIM**: 3012210013
- **Email**: em.wiyanto22@student.uisi.ac.id
- **GitHub**: [@emwiyanto3012210013](https://github.com/emwiyanto3012210013)

## Daftar File

| Bagian | File | Deskripsi |
| --- | --- | --- |
| Latihan 1: push & pop | [`lib/latihan1_push_pop.dart`](./lib/latihan1_push_pop.dart) | Dua halaman (**Beranda** dan **Tentang**) yang saling berpindah menggunakan `Navigator.push` dan `Navigator.pop`. |
| Latihan 2: Kirim data | [`lib/latihan2_kirim_data.dart`](./lib/latihan2_kirim_data.dart) | Daftar 3 produk (`Produk`); mengetuk salah satu membuka halaman detail berisi nama dan harga lewat constructor. |
| Latihan 3: Named routes | [`lib/latihan3_named_routes.dart`](./lib/latihan3_named_routes.dart) | 3 halaman (`'/'`, `'/detail'`, `'/setelan'`) menggunakan named routes serta mengirim satu argumen lewat `Navigator.pushNamed`. |
| Tambahan: BottomNavigationBar | [`lib/bonus_bottom_nav.dart`](./lib/bonus_bottom_nav.dart) | 3 tab (**Beranda**, **Cari**, **Profil**) menggunakan `BottomNavigationBar` di dalam `StatefulWidget`. |
| Menu Gabungan | [`lib/main.dart`](./lib/main.dart) | Menu utama untuk membuka keempat latihan dari satu aplikasi. |
| Pengujian | [`test/widget_test.dart`](./test/widget_test.dart) | Widget test untuk memverifikasi keempat fitur navigasi. |

## Cara Menjalankan

Menjalankan menu gabungan (berisi semua latihan):
```bash
flutter pub get
flutter run
```

Atau menjalankan masing-masing file secara langsung:
```bash
flutter run -t lib/latihan1_push_pop.dart
flutter run -t lib/latihan2_kirim_data.dart
flutter run -t lib/latihan3_named_routes.dart
flutter run -t lib/bonus_bottom_nav.dart
```

Menjalankan widget test:
```bash
flutter test
```

## Screenshot Tampilan

### Latihan 1: push & pop
![Latihan 1: push & pop](./screenshots/latihan1_push_pop.png)

### Latihan 2: Kirim data (Daftar 3 Produk)
![Latihan 2: Kirim data](./screenshots/latihan2_kirim_data.png)

### Latihan 3: Named routes
![Latihan 3: Named routes](./screenshots/latihan3_named_routes.png)

### Tambahan: BottomNavigationBar (Beranda, Cari, Profil)
![Bonus: BottomNavigationBar](./screenshots/bonus_bottom_nav.png)
