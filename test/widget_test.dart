import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:uts/main.dart';

void main() {
  testWidgets('All 4 UI screens render and navigate cleanly', (tester) async {
    await tester.pumpWidget(const WarungMangUjangApp());

    // Layar 1: Halaman Utama (HomeScreen)
    expect(find.text('Warung\nMang Ujang'), findsOneWidget);
    expect(find.text('Order Now'), findsOneWidget);
    expect(find.text('Bakso Urat'), findsOneWidget);
    expect(find.text('Soto Betawi'), findsNWidgets(2));

    // Navigasi ke Layar 2: EmptyCartScreen lewat tombol notifikasi
    await tester.tap(find.byIcon(Icons.notifications_none_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Pesanan'), findsOneWidget);
    expect(find.text('Keranjang masih kosong'), findsOneWidget);
    expect(find.text('Rp. 0'), findsOneWidget);

    // Kembali ke HomeScreen
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // Navigasi ke Layar 3: CartScreen lewat tombol Order Now
    await tester.tap(find.text('Order Now'));
    await tester.pumpAndSettle();
    expect(find.text('Pesanan'), findsOneWidget);
    expect(find.text('Bakso Urat'), findsOneWidget);
    expect(find.text('Soto Betawi'), findsOneWidget);
    expect(find.text('Es Kelapa Muda'), findsOneWidget);
    expect(find.text('Rp. 44000'), findsOneWidget);

    // Navigasi ke Layar 4: PaymentSuccessScreen lewat tombol Bayar Sekarang
    await tester.tap(find.text('Bayar Sekarang'));
    await tester.pumpAndSettle();
    expect(find.text('Pembayaran'), findsOneWidget);
    expect(find.text('Berhasil'), findsOneWidget);
    expect(find.text('Total bayar : Rp 44000 (3 item)'), findsOneWidget);
    expect(find.text('Kembali'), findsOneWidget);
    expect(find.text('Lihat ringkasan order'), findsOneWidget);

    // Kembali ke HomeScreen lewat tombol Kembali
    await tester.tap(find.text('Kembali'));
    await tester.pumpAndSettle();
    expect(find.text('Warung\nMang Ujang'), findsOneWidget);
  });
}
