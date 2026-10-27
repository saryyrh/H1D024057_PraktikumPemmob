import 'package:belajarflutter/column_widget.dart';
import 'package:belajarflutter/hello_world.dart';
import 'package:belajarflutter/main.dart';
import 'package:belajarflutter/row_widget.dart';
import 'package:belajarflutter/ui/produk_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Menampilkan List Data Produk pada MyApp', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('List Data Produk'), findsOneWidget);
    expect(find.text('Kulkas'), findsOneWidget);
    expect(find.text('Playstation'), findsOneWidget);
    expect(find.text('Radio'), findsOneWidget);
  });

  testWidgets('Menampilkan HelloWorld, ColumnWidget, dan RowWidget', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HelloWorld()));
    expect(find.text('Hello World'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: ColumnWidget()));
    expect(find.text('Kolom 1'), findsOneWidget);
    expect(find.text('Kolom 4'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: RowWidget()));
    expect(find.text('Row 1'), findsOneWidget);
    expect(find.text('Row 4'), findsOneWidget);
  });

  testWidgets('Navigasi ProdukForm ke ProdukDetail', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProdukForm()));

    await tester.enterText(find.byType(TextField).at(0), 'P001');
    await tester.enterText(find.byType(TextField).at(1), 'Laptop');
    await tester.enterText(find.byType(TextField).at(2), '7500000');

    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Kode Produk : P001'), findsOneWidget);
    expect(find.text('Nama Produk : Laptop'), findsOneWidget);
    expect(find.text('Harga Produk : 7500000'), findsOneWidget);
  });
}
