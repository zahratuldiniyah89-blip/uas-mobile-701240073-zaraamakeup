:::writing{variant="document" id="83192"}
# ZARAA MAKEUP

Aplikasi **Zaraa Makeup** merupakan aplikasi mobile pemesanan jasa makeup yang dikembangkan menggunakan Flutter dan Dart. Aplikasi ini membantu pengguna melihat katalog layanan makeup, memilih layanan, melakukan pemesanan, serta melihat riwayat booking. Admin dapat mengelola katalog layanan dan data pemesanan melalui aplikasi.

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

### A. Fitur Pengguna
- Registrasi akun pengguna.
- Login dan autentikasi menggunakan Firebase Authentication.
- Melihat dashboard aplikasi.
- Melihat katalog layanan makeup.
- Melihat detail dan harga layanan.
- Menambahkan layanan ke keranjang.
- Mengisi formulir pemesanan atau booking.
- Melihat riwayat pemesanan.
- Melihat status booking.
- Mendukung penyimpanan booking lokal pada perangkat Android ketika penyimpanan Firebase mengalami kendala.

### B. Fitur Admin
- Login admin.
- Melihat data booking pengguna.
- Melihat detail pemesanan.
- Mengubah status booking.
- Menambahkan layanan makeup.
- Mengedit informasi dan harga layanan.
- Menghapus layanan dari katalog.
- Mengelola ketersediaan layanan.

## 3. Screenshot Aplikasi

Screenshot berikut digunakan sebagai dokumentasi tampilan dan pengujian aplikasi.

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

### C. Aplikasi Android

**Aplikasi Terpasang di HP**

![Aplikasi Android](screenshots/Android/02-aplikasi-terpasang.jpeg)

**Dashboard di HP**

![Dashboard Android](screenshots/Android/03-dashboard-hp.jpeg)

### D. Dokumentasi Pengujian

**Flutter Analyze**

![Flutter Analyze](screenshots/Pengujian/01-flutter-analyze.png)

**Flutter Test**

![Flutter Test](screenshots/Pengujian/02-flutter-test.png)

**Build APK Release**

![Build Release](screenshots/Pengujian/03-build-release.png)

## 4. Teknologi dan Paket yang Digunakan

- **Flutter**: Framework untuk pengembangan aplikasi mobile.
- **Dart**: Bahasa pemrograman.
- **Firebase Authentication**: Autentikasi pengguna dan admin.
- **Cloud Firestore**: Penyimpanan data booking dan katalog layanan.
- **Provider**: State management aplikasi.
- **HTTP**: Kebutuhan komunikasi HTTP.
- **SQFlite**: Penyimpanan data lokal pada perangkat Android.
- **Path**: Pengelolaan lokasi penyimpanan database.
- **Intl**: Pengolahan format tanggal dan angka.

## 5. Struktur Project

```text
ZARAA_MAKEUP_FLUTTER/
│
├── android/
├── assets/
│   └── images/
│       └── catalog/
│
├── lib/
│   ├── models/
│   ├── providers/
│   ├── screens/
│   ├── services/
│   ├── widgets/
│   ├── firebase_options.dart
│   └── main.dart
│
├── screenshots/
│   ├── Admin/
│   ├── Android/
│   ├── Pengguna/
│   └── Pengujian/
│
├── test/
│
├── web/
│
├── .firebaserc
├── .gitignore
├── firebase.json
├── firestore.rules
├── pubspec.lock
├── pubspec.yaml
└── README.md
```

## 6. Cara Menjalankan Aplikasi

Pastikan Flutter, Dart, dan Android SDK sudah terpasang.

### Langkah 1. Clone Repository

```bash
git clone https://github.com/zahratuldiniyah89-blip/uas-mobile-701240073-zaraamakeup.git
```

### Langkah 2. Masuk ke Folder Project

```bash
cd uas-mobile-701240073-zaraamakeup
```

### Langkah 3. Instal Dependency

```bash
flutter pub get
```

### Langkah 4. Periksa Konfigurasi Firebase

Pastikan konfigurasi Firebase tersedia dan sesuai dengan project Firebase yang digunakan.

### Langkah 5. Jalankan Aplikasi

Hubungkan perangkat Android atau gunakan emulator, kemudian jalankan:

```bash
flutter run
```

### Langkah 6. Pemeriksaan Kode

```bash
flutter analyze
```

### Langkah 7. Menjalankan Pengujian

```bash
flutter test
```

## 7. Hasil Build dan Pengujian

- APK release aplikasi telah dibuat.
- Aplikasi telah dipasang pada perangkat Android OPPO A38.
- Pemeriksaan kode menggunakan `flutter analyze` sebelumnya menghasilkan `No issues found!`.
- Pengujian menggunakan `flutter test` telah berhasil dijalankan.
- Pengujian model booking dan layanan mencakup proses konversi data menggunakan `toMap()`, `fromMap()`, `toJson()`, dan `fromJson()`.
- Pengujian keranjang mencakup penambahan, pengurangan, penghapusan layanan, dan perhitungan total.

## 8. Download APK

**Versi:** 1.0.0

**Link APK:**

[Unduh Zaraa Makeup melalui GitHub Releases](https://github.com/zahratuldiniyah89-blip/uas-mobile-701240073-zaraamakeup/releases/tag/v1.0.0)

## 9. Video Demonstrasi

Video demonstrasi merupakan dokumentasi tambahan yang menjelaskan penggunaan aplikasi, meliputi fitur pengguna, fitur admin, proses booking, pengelolaan katalog, serta pengujian aplikasi.

Tautan video demonstrasi akan ditambahkan setelah video selesai dibuat dan diunggah.

## 10. Akun Pengujian

Akun pengguna dan admin digunakan untuk demonstrasi serta pengujian aplikasi.

Informasi akun pengujian diberikan secara terpisah untuk keperluan demonstrasi. Kredensial pribadi dan konfigurasi rahasia Firebase tidak dicantumkan dalam repository publik.

## 11. Catatan Pengembangan

Aplikasi Zaraa Makeup dikembangkan sebagai proyek Ujian Akhir Semester (UAS) mata kuliah Pemrograman Mobile.

Pengembangan aplikasi meliputi perancangan antarmuka, implementasi navigasi, autentikasi, pengelolaan katalog, pemesanan layanan, pengelolaan riwayat booking, penyimpanan data, serta pengujian aplikasi.

Aplikasi menggunakan Firebase sebagai layanan backend dan SQLite sebagai penyimpanan lokal pada perangkat Android sesuai implementasi aplikasi.
:::