# ZARAA MAKEUP

Aplikasi pemesanan layanan makeup berbasis Flutter dengan Firebase Authentication, Cloud Firestore, katalog layanan, keranjang, checkout, riwayat booking, pengelolaan admin, dan Firebase Hosting.

## Fitur
- Registrasi dan login pengguna.
- Login admin berdasarkan dokumen `admins/{uid}` di Firestore.
- Katalog layanan dengan foto dari URL gambar langsung.
- Keranjang dan checkout booking.
- Riwayat booking pengguna.
- Admin melihat semua booking dan mengubah status.
- Pengguna dapat menghapus booking miliknya sendiri; admin dapat menghapus booking sesuai kewenangannya.
- Pengelolaan katalog oleh admin.

## Teknologi
Flutter, Dart, Provider, Firebase Authentication, Cloud Firestore, Firebase Hosting.

## Menjalankan
Lihat [PANDUAN_FINAL.md](PANDUAN_FINAL.md) untuk langkah Windows, pengaturan Firebase, pengujian, hosting, APK, GitHub, screenshot, dan laporan.

## Website
https://zaraa-makeup.web.app

## Catatan
Foto katalog harus menggunakan URL gambar langsung (Direct Link), bukan link halaman gambar. Jangan memasukkan kredensial, token, atau file rahasia ke repository.
