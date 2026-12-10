# ZARAA MAKEUP – Panduan Menjalankan dan Mengelola Katalog

## Menjalankan proyek
1. Ekstrak ZIP ke folder, misalnya `C:\Flutter Project\ZARAA_MAKEUP_FLUTTER`.
2. Buka folder proyek di VS Code atau Android Studio.
3. Jalankan `flutter pub get`.
4. Jalankan `flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080`, lalu buka `http://localhost:8080`.

## Persiapan Firebase
1. Pastikan Firebase Authentication (Email/Password) dan Cloud Firestore aktif.
2. Pastikan akun admin sudah memiliki dokumen di koleksi `admins`, dengan Document ID sama persis dengan UID akun admin.
3. Aktifkan **Firebase Storage** di Firebase Console untuk project `zaraa-makeup`.
4. Dari terminal pada folder proyek, jalankan `firebase login` jika belum login.
5. Deploy aturan keamanan terbaru:
   `firebase deploy --only firestore:rules,storage`
6. Jika Firebase CLI belum terpasang: `npm install -g firebase-tools`.

## Mengelola katalog dari akun admin
1. Login menggunakan akun admin.
2. Pada halaman admin booking, tekan ikon toko di bagian kanan atas untuk membuka **Kelola Katalog**.
3. Tekan **Tambah Layanan** untuk memasukkan nama, kategori, harga dalam angka rupiah (contoh `250000`), deskripsi, foto, dan status ketersediaan.
4. Tekan **Edit** pada layanan untuk mengubah informasinya. Tekan ikon tempat sampah untuk menghapus layanan.
5. Perubahan tersimpan di Firestore dan katalog pelanggan akan menerima pembaruan secara langsung.

Foto katalog diunggah ke Firebase Storage. File foto dibatasi maksimal 5 MB dan harus berupa gambar. Aturan Firestore dan Storage di file `firestore.rules` serta `storage.rules` membatasi perubahan katalog dan upload foto hanya untuk akun admin.

## Catatan penting
- Saat koleksi `services` masih kosong, katalog pelanggan menampilkan lima layanan awal yang sudah ada di aplikasi. Ketika admin pertama kali membuka Kelola Katalog, lima layanan awal akan disalin ke Firestore. Harga awal tidak diubah.
- Mengubah harga katalog tidak mengubah nominal pada booking lama yang sudah tersimpan.
- Setelah menambahkan package `firebase_storage` dan `image_picker`, jalankan `flutter pub get` sebelum build.
- Setelah aturan Firebase dipasang dan Storage diaktifkan, build web dan deploy ulang Hosting jika ingin perubahan kode tampil pada website online.

## Perintah build dan deploy web
```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build web --release
firebase deploy --only hosting
```
