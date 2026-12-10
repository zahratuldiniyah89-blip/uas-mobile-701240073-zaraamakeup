# ZARAA MAKEUP

Aplikasi mobile **Zaraa Makeup** merupakan aplikasi pemesanan jasa makeup yang dikembangkan menggunakan Flutter. Aplikasi ini membantu pengguna melihat katalog layanan makeup, memilih layanan, melakukan pemesanan, dan melihat riwayat booking. Admin dapat mengelola katalog layanan serta data pemesanan.

## 1. Identitas Mahasiswa

| Keterangan | Data |
|---|---|
| Nama | Zahratul Diniah |
| NIM | 701240073 |
| Kelas | SI 5C |
| Program Studi | Sistem Informasi |
| Mata Kuliah | Pemrograman Mobile |
| Institusi | UIN Sulthan Thaha Saifuddin Jambi |

## 2. Fitur Aplikasi

### Fitur Pengguna
- Registrasi akun pengguna.
- Login dan autentikasi pengguna.
- Melihat dashboard aplikasi.
- Melihat katalog layanan makeup.
- Melihat detail dan harga layanan.
- Menambahkan layanan ke keranjang.
- Mengisi formulir booking.
- Melihat riwayat pemesanan.

### Fitur Admin
- Login admin.
- Melihat dashboard admin.
- Melihat data booking pengguna.
- Melihat detail pemesanan.
- Mengubah status booking.
- Menambahkan layanan makeup.
- Mengedit informasi dan harga layanan.
- Menghapus layanan dari katalog.

## 3. Screenshot Aplikasi

### A. Halaman Pengguna

**Registrasi**

![Register](screenshots/Pengguna/01-register.jpeg)

**Login**

![Login](screenshots/Pengguna/03-login.jpeg)

**Dashboard**

![Dashboard](screenshots/Pengguna/04-dashboard.jpeg)

**Katalog Layanan**

![Katalog](screenshots/Pengguna/05-katalog.jpeg)

**Detail Layanan**

![Detail Layanan](screenshots/Pengguna/06-detail-layanan.jpeg)

**Keranjang Booking**

![Keranjang](screenshots/Pengguna/08-keranjang-booking.jpeg)

**Booking Berhasil**

![Booking Berhasil](screenshots/Pengguna/11-booking-berhasil.jpeg)

**Riwayat Booking**

![Riwayat Booking](screenshots/Pengguna/12-riwayat-booking.jpeg)

### B. Halaman Admin

**Login Admin**

![Login Admin](screenshots/Admin/01-login-admin.jpeg)

**Data Booking**

![Data Booking](screenshots/Admin/02-data-booking.jpeg)

**Detail Booking**

![Detail Booking](screenshots/Admin/03-detail-booking.jpeg)

**Edit Status Booking**

![Edit Status Booking](screenshots/Admin/04-edit-status-booking.jpeg)

**Katalog Admin**

![Katalog Admin](screenshots/Admin/06-katalog-admin.jpeg)

**Tambah Layanan**

![Tambah Layanan](screenshots/Admin/07-tambah-layanan.jpeg)

**Edit Layanan**

![Edit Layanan](screenshots/Admin/08-edit-layanan.jpeg)

### C. Pengujian dan Aplikasi Android

**Aplikasi Terpasang di HP**

![Aplikasi Android](screenshots/Android/02-aplikasi-terpasang.jpeg)

**Dashboard di HP**

![Dashboard Android](screenshots/Android/03-dashboard-hp.jpeg)

**Flutter Analyze**

![Flutter Analyze](screenshots/Pengujian/01-flutter-analyze.png)

**Flutter Test**

![Flutter Test](screenshots/Pengujian/02-flutter-test.png)

**Build APK Release**

![Build Release](screenshots/Pengujian/03-build-release.png)
## 4. Teknologi dan Paket yang Digunakan

- Flutter dan Dart sebagai framework dan bahasa pemrograman.
- Firebase Authentication untuk autentikasi pengguna.
- Cloud Firestore untuk penyimpanan dan pengelolaan data.
- Provider untuk state management.
- HTTP untuk kebutuhan komunikasi HTTP.
- SQFlite untuk dukungan penyimpanan database lokal sesuai implementasi project.
- Intl untuk pengolahan format tanggal dan angka.

## 5. Struktur Project

```text
ZARAA_MAKEUP_FLUTTER/
â”œâ”€â”€ android/
â”œâ”€â”€ assets/
â”‚   â””â”€â”€ images/
â”œâ”€â”€ lib/
â”‚   â”œâ”€â”€ models/
â”‚   â”œâ”€â”€ providers/
â”‚   â”œâ”€â”€ screens/
â”‚   â”œâ”€â”€ services/
â”‚   â””â”€â”€ widgets/
â”œâ”€â”€ screenshots/
â”‚   â”œâ”€â”€ pengguna/
â”‚   â”œâ”€â”€ admin/
â”‚   â”œâ”€â”€ android/
â”‚   â”œâ”€â”€ pengujian/
â”‚   â”œâ”€â”€ github/
â”‚   â””â”€â”€ perancangan/
â”œâ”€â”€ pubspec.yaml
â”œâ”€â”€ analysis_options.yaml
â””â”€â”€ README.md
```

## 6. Cara Menjalankan Aplikasi

Pastikan Flutter dan Android SDK sudah terpasang.

1. Clone repository:

```bash
git clone https://github.com/zahratuldiniyah89-blip/uas-mobile-701240073-zaraamakeup.git
```

2. Masuk ke folder project:

```bash
cd uas-mobile-701240073-zaraamakeup
```

3. Unduh dependency:

```bash
flutter pub get
```

4. Pastikan konfigurasi Firebase tersedia dan sesuai dengan project Firebase yang digunakan.

5. Jalankan aplikasi:

```bash
flutter run
```

Untuk memeriksa kode:

```bash
flutter analyze
```

Untuk menjalankan pengujian:

```bash
flutter test
```

## 7. Hasil Build dan Pengujian

- APK release telah dibuat.
- APK telah dipasang pada perangkat OPPO A38.
- Pemeriksaan kode menggunakan `flutter analyze` menghasilkan `No issues found!`.
- Pengujian aplikasi menggunakan `flutter test` telah dijalankan. Hasil akhirnya dicantumkan berdasarkan output pengujian.

## 8. Download APK

**Versi:** 1.0.0

**Link APK:** [Unduh Zaraa Makeup melalui GitHub Releases](https://github.com/zahratuldiniyah89-blip/uas-mobile-701240073-zaraamakeup/releases/tag/v1.0.0)

## 9. Video Demonstrasi

Video demonstrasi aplikasi akan memuat penjelasan fitur pengguna, fitur admin, proses pemesanan, struktur kode, dan pengujian aplikasi.

**Link Video:** [Masukkan tautan video demonstrasi di sini]

## 10. Akun Pengujian

Akun pengguna dan admin disediakan untuk keperluan demonstrasi dan pengujian aplikasi.

- Akun pengguna: [Masukkan akun uji]
- Akun admin: [Masukkan akun uji]

*Jangan mencantumkan password akun pribadi atau kredensial Firebase.*

## 11. Catatan Pengembangan

Aplikasi Zaraa Makeup dikembangkan sebagai proyek UAS mata kuliah Pemrograman Mobile. Pengembangan meliputi perancangan tampilan, implementasi navigasi, autentikasi, pengelolaan katalog, pemesanan layanan, penyimpanan data, serta pengujian aplikasi.
