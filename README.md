# UTSMobile_5A_0053

Aplikasi mobile Flutter **Warung Mang Ujang** untuk menampilkan daftar menu makanan/minuman, keranjang pesanan, dan halaman status pembayaran.

## Daftar Layar

1. **Halaman Utama (`lib/screens/home_screen.dart`)**
   Menampilkan top bar, banner **Warung Mang Ujang** dengan tombol *Order Now*, serta daftar menu pada bagian **Available Menu**.
2. **Keranjang Kosong (`lib/screens/empty_cart_screen.dart`)**
   Menampilkan status saat keranjang pesanan belum memiliki item (*"Keranjang masih kosong"*).
3. **Keranjang Pesanan (`lib/screens/cart_screen.dart`)**
   Menampilkan daftar item pesanan (Bakso Urat, Soto Betawi, Es Kelapa Muda), ringkasan total bayar, dan tombol menuju pembayaran.
4. **Pembayaran Berhasil (`lib/screens/payment_success_screen.dart`)**
   Menampilkan konfirmasi **Pembayaran Berhasil**, total pembayaran, serta tombol kembali ke beranda atau melihat ringkasan order.

## Struktur Proyek

```text
lib/
├── main.dart
├── screens/
│   ├── home_screen.dart
│   ├── empty_cart_screen.dart
│   ├── cart_screen.dart
│   └── payment_success_screen.dart
├── theme/
│   └── app_colors.dart
└── widgets/
    ├── app_images.dart
    └── pesanan_shell.dart
```

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

Untuk memeriksa kode dengan Flutter analyzer:

```bash
flutter analyze
```

## Repositori

- GitHub: https://github.com/andifry7/UTSMobile_5A_0053
