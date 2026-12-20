import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latihan_pertemuan3_navigasi/bonus_bottom_nav.dart';
import 'package:latihan_pertemuan3_navigasi/latihan1_push_pop.dart';
import 'package:latihan_pertemuan3_navigasi/latihan2_kirim_data.dart';
import 'package:latihan_pertemuan3_navigasi/latihan3_named_routes.dart';

void main() {
  testWidgets('Latihan 1: Beranda push ke Tentang lalu pop kembali',
      (tester) async {
    await tester.pumpWidget(const Latihan1App());

    expect(find.text('Halaman Beranda'), findsOneWidget);

    await tester.tap(find.text('Ke Halaman Tentang'));
    await tester.pumpAndSettle();

    expect(find.text('Halaman Tentang'), findsOneWidget);

    await tester.tap(find.text('Kembali ke Beranda'));
    await tester.pumpAndSettle();

    expect(find.text('Halaman Beranda'), findsOneWidget);
  });

  testWidgets('Latihan 2: Daftar 3 produk dan kirim data ke halaman detail',
      (tester) async {
    await tester.pumpWidget(const Latihan2App());

    expect(find.text('Keyboard Mechanical'), findsOneWidget);
    expect(find.text('Mouse Wireless'), findsOneWidget);
    expect(find.text('Headset Gaming'), findsOneWidget);

    await tester.tap(find.text('Keyboard Mechanical'));
    await tester.pumpAndSettle();

    expect(find.text('Keyboard Mechanical'), findsNWidgets(2));
    expect(find.text('Rp 450.000'), findsOneWidget);
  });

  testWidgets('Latihan 3: 3 halaman named routes dan kirim argumen',
      (tester) async {
    await tester.pumpWidget(const Latihan3App());

    expect(find.text('Named Routes (3 Halaman)'), findsOneWidget);

    await tester.tap(find.text('Ke Detail (Kirim Argumen)'));
    await tester.pumpAndSettle();

    expect(find.text('Halo, Em Sandi Satu Wiyanto!'), findsOneWidget);

    await tester.tap(find.text('Lanjut ke Setelan'));
    await tester.pumpAndSettle();

    expect(find.text('Halaman Setelan'), findsOneWidget);
  });

  testWidgets('Bonus: BottomNavigationBar berpindah antar 3 tab',
      (tester) async {
    await tester.pumpWidget(const BonusBottomNavApp());

    expect(find.text('Halaman Beranda'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();
    expect(find.text('Halaman Cari'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();
    expect(find.text('Halaman Profil'), findsOneWidget);
  });
}
