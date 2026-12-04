import 'package:flutter/material.dart';

/// Avatar profil pengguna berbentuk lingkaran menggunakan aset gambar.
class UserAvatarImage extends StatelessWidget {
  const UserAvatarImage({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ClipOval(
        child: Image.asset(
          'assets/images/profil.jpg',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

/// Gambar toko/warung untuk banner pada Layar 1.
class WarungStallImage extends StatelessWidget {
  const WarungStallImage({
    super.key,
    this.width = 128,
    this.height = 96,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Image.asset(
        'assets/images/toko.png',
        fit: BoxFit.contain,
        alignment: Alignment.centerRight,
      ),
    );
  }
}

enum FoodImageType { baksoUrat, sotoBetawi, esKelapaMuda }

/// Aset gambar makanan dan minuman sesuai 3 item menu pada desain.
class FoodImage extends StatelessWidget {
  const FoodImage({
    super.key,
    required this.type,
    this.size = 64,
  });

  final FoodImageType type;
  final double size;

  String get _assetPath {
    switch (type) {
      case FoodImageType.baksoUrat:
        return 'assets/images/bakso_urat.jpg';
      case FoodImageType.sotoBetawi:
        return 'assets/images/soto_betawi.jpg';
      case FoodImageType.esKelapaMuda:
        return 'assets/images/es_kelapa_muda.jpg';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.asset(
          _assetPath,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

/// Gambar keranjang belanja untuk halaman keranjang kosong ("Pesanan").
class EmptyBasketImage extends StatelessWidget {
  const EmptyBasketImage({super.key, this.size = 128});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        'assets/images/keranjang.png',
        fit: BoxFit.contain,
      ),
    );
  }
}

/// Gambar struk dengan lencana centang teal untuk halaman pembayaran berhasil.
class PaymentReceiptImage extends StatelessWidget {
  const PaymentReceiptImage({super.key, this.size = 156});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        'assets/images/struk.png',
        fit: BoxFit.contain,
      ),
    );
  }
}
