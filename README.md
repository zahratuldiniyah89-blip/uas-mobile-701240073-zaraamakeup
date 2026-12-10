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

![Register](screenshots/pengguna/01-register.png)

**Login**

![Login](screenshots/pengguna/03-login.png)

**Dashboard**

![Dashboard](screenshots/pengguna/04-dashboard.png)

**Katalog Layanan**

![Katalog](screenshots/pengguna/05-katalog.png)

**Detail Layanan**

![Detail Layanan](screenshots/pengguna/06-detail-layanan.png)

**Keranjang**

![Keranjang](screenshots/pengguna/08-keranjang.png)

**Booking Berhasil**

![Booking Berhasil](screenshots/pengguna/11-booking-berhasil.png)

**Riwayat Booking**

![Riwayat Booking](screenshots/pengguna/12-riwayat-booking.png)

### B. Halaman Admin

**Dashboard Admin**

![Dashboard Admin](screenshots/admin/02-dashboard-admin.png)

**Data Booking**

![Data Booking](screenshots/admin/03-data-booking.png)

**Katalog Admin**

![Katalog Admin](screenshots/admin/06-katalog-admin.png)

**Tambah Layanan**

![Tambah Layanan](screenshots/admin/07-tambah-layanan.png)

**Edit Layanan**

![Edit Layanan](screenshots/admin/09-edit-layanan.png)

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
├── android/
├── assets/
│   └── images/
├── lib/
│   ├── models/
│   ├── providers/
│   ├── screens/
│   ├── services/
│   └── widgets/
├── screenshots/
│   ├── pengguna/
│   ├── admin/
│   ├── android/
│   ├── pengujian/
│   ├── github/
│   └── perancangan/
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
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