import 'package:belajarflutter/about_page.dart';
import 'package:belajarflutter/column_widget.dart';
import 'package:belajarflutter/hello_world.dart';
import 'package:belajarflutter/login_page.dart' as modul3;
import 'package:belajarflutter/main.dart';
import 'package:belajarflutter/row_widget.dart';
import 'package:belajarflutter/ui/login_page.dart' as tokokita_login;
import 'package:belajarflutter/ui/produk_detail.dart';
import 'package:belajarflutter/ui/produk_form.dart';
import 'package:belajarflutter/ui/registrasi_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Menampilkan HelloWorld, ColumnWidget, dan RowWidget (Modul 2)',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HelloWorld()));
    expect(find.text('Hello World'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: ColumnWidget()));
    expect(find.text('Kolom 1'), findsOneWidget);
    expect(find.text('Kolom 4'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: RowWidget()));
    expect(find.text('Row 1'), findsOneWidget);
    expect(find.text('Row 4'), findsOneWidget);
  });

  testWidgets('Login Modul 3 menyimpan username dan navigasi Sidemenu',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: modul3.LoginPage()));

    await tester.enterText(find.byType(TextField).at(0), 'admin');
    await tester.enterText(find.byType(TextField).at(1), 'admin');

    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    expect(find.text('Anda Berhasil Login'), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(find.text('Ini adalah halaman User admin'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();

    expect(find.byType(AboutPage), findsOneWidget);
  });

  testWidgets('MyApp menampilkan List Produk dan navigasi ke Detail & Edit',
      (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('List Produk'), findsOneWidget);
    expect(find.text('Kamera'), findsOneWidget);
    expect(find.text('Kulkas'), findsOneWidget);
    expect(find.text('Mesin Cuci'), findsOneWidget);

    await tester.tap(find.text('Kamera'));
    await tester.pumpAndSettle();

    expect(find.byType(ProdukDetail), findsOneWidget);
    expect(find.text('Kode : A001'), findsOneWidget);
    expect(find.text('Nama : Kamera'), findsOneWidget);
    expect(find.text('Harga : Rp. 5000000'), findsOneWidget);

    await tester.tap(find.text('EDIT'));
    await tester.pumpAndSettle();

    expect(find.byType(ProdukForm), findsOneWidget);
    expect(find.text('UBAH PRODUK'), findsOneWidget);
    expect(find.text('UBAH'), findsOneWidget);
  });

  testWidgets('Tombol tambah membuka ProdukForm mode TAMBAH PRODUK',
      (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('TAMBAH PRODUK'), findsOneWidget);
    expect(find.text('SIMPAN'), findsOneWidget);

    await tester.tap(find.text('SIMPAN'));
    await tester.pump();
    expect(find.text('Kode Produk harus diisi'), findsOneWidget);
  });

  testWidgets('LoginPage Toko Kita membuka RegistrasiPage dan validasi form',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: tokokita_login.LoginPage()),
    );

    await tester.tap(find.text('Registrasi'));
    await tester.pumpAndSettle();

    expect(find.byType(RegistrasiPage), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    expect(find.text('Nama harus diisi minimal 3 karakter'), findsOneWidget);
    expect(find.text('Email harus diisi'), findsOneWidget);
    expect(
      find.text('Password harus diisi minimal 6 karakter'),
      findsOneWidget,
    );
  });
}
