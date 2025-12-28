import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator/main.dart';

void main() {
  testWidgets('Kalkulator penjumlahan bekerja dengan benar',
      (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(MyApp());

    // Pastikan hasil awal 0
    expect(find.text('Hasil: 0'), findsOneWidget);

    // Masukkan angka A = 3
    await tester.enterText(find.byType(TextField).at(0), '3');

    // Masukkan angka B = 2
    await tester.enterText(find.byType(TextField).at(1), '2');

    // Tekan tombol Hitung
    await tester.tap(find.text('Hitung'));
    await tester.pump();

    // Pastikan hasilnya 5
    expect(find.text('Hasil: 5'), findsOneWidget);
  });
}
