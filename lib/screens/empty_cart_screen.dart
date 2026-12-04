import 'package:flutter/material.dart';

import '../widgets/app_images.dart';
import '../widgets/pesanan_shell.dart';

/// Layar 2: Tampilan keranjang kosong ("Keranjang masih kosong").
class EmptyCartScreen extends StatelessWidget {
  const EmptyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PesananShell(
      totalLabel: 'Rp. 0',
      onPayPressed: null,
      headerBody: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EmptyBasketImage(size: 132),
              SizedBox(height: 22),
              Text(
                'Keranjang masih kosong',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Yuk, tambahkan makanan atau minuman favoritmu!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFD5ECEF),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
