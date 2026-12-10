# PANDUAN FINAL ZARAA MAKEUP

Panduan ini untuk Windows 10/11, Flutter, Firebase Authentication, Cloud Firestore, dan Firebase Hosting. Aplikasi menggunakan URL gambar langsung untuk foto katalog; foto tidak diunggah ke Firebase Storage.

## A. Persiapan dan ekstraksi project

1. Unduh ZIP project revisi dari ChatGPT.
2. Klik kanan ZIP > **Extract All**.
3. Simpan folder hasil ekstrak, disarankan `C:\Flutter Project\ZARAA_MAKEUP_FLUTTER`.
4. Jangan menjalankan project dari dalam ZIP. Jangan menghapus folder `lib`, `assets`, `android`, `web`, atau file konfigurasi Firebase.
5. Buka VS Code > File > Open Folder > pilih `C:\Flutter Project\ZARAA_MAKEUP_FLUTTER`.
6. Pilih Terminal > New Terminal. Pastikan terminal berada di folder project. Jika belum, jalankan:

```powershell
cd "C:\Flutter Project\ZARAA_MAKEUP_FLUTTER"
```

## B. Periksa Flutter dan ambil dependencies

Jalankan satu per satu:

```powershell
flutter --version
flutter doctor
flutter clean
flutter pub get
dart format lib test
flutter analyze
```

Jika `flutter analyze` menampilkan error, jangan lanjut build/deploy. Simpan atau screenshot seluruh pesan error untuk diperbaiki. Warning perlu diperiksa; target akhir tidak ada error.

## C. Persiapan Firebase

Project Firebase yang dipakai: `zaraa-makeup`.

1. Buka https://console.firebase.google.com/ dan pilih project **zaraa-makeup**.
2. Authentication > Sign-in method: pastikan **Email/Password** aktif.
3. Firestore Database: pastikan database sudah dibuat.
4. Firestore > Data > koleksi `admins`: pastikan ada dokumen dengan **Document ID sama persis dengan UID akun admin** dari Authentication > Users. Jangan memakai email sebagai Document ID kecuali memang sama dengan UID.
5. Jangan membuat aturan publik yang mengizinkan semua orang mengubah/menghapus data.

### Deploy Firestore Rules

Pasang Node.js LTS jika belum ada. Buka terminal project dan jalankan:

```powershell
npm install -g firebase-tools
firebase --version
firebase login
firebase projects:list
firebase use zaraa-makeup
firebase deploy --only firestore:rules
```

Pastikan terminal menyatakan deploy rules berhasil. File `firestore.rules` yang disertakan mengatur:
- Pengguna hanya dapat membaca booking miliknya.
- Admin yang terdaftar di `admins/{UID}` dapat membaca semua booking dan mengubah status.
- Pengguna hanya dapat menghapus booking dengan `uid` miliknya sendiri.
- Admin dapat menghapus booking mana pun.
- Hanya admin yang dapat menambah, mengubah, atau menghapus layanan katalog.
- Katalog dapat dibaca pengguna tanpa login.

Jika perintah deploy gagal, jangan mengubah rules menjadi akses publik. Salin pesan error untuk diperiksa.

## D. Menjalankan website secara lokal

Di terminal VS Code:

```powershell
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
```

Buka Chrome/Edge dan kunjungi:

`http://localhost:8080`

Terminal harus tetap terbuka selama website lokal digunakan. Untuk menghentikan server tekan `Ctrl + C` di terminal.

## E. Pengujian fitur sebagai pengguna

Gunakan akun pengguna biasa, bukan akun admin.

1. Daftar akun baru atau login.
2. Pastikan masuk ke halaman katalog.
3. Buka detail layanan dan periksa foto, nama, deskripsi, serta harga.
4. Tambahkan layanan ke keranjang; uji tombol tambah, kurang, dan hapus item.
5. Lanjut ke checkout.
6. Uji validasi dengan mengosongkan nama/alamat/jadwal dan nomor HP tidak valid.
7. Isi data valid, pilih jadwal dan metode pembayaran, lalu konfirmasi booking.
8. Catat kode booking dan pastikan status awal **Menunggu Konfirmasi**.
9. Buka riwayat booking. Perluas salah satu booking dan tekan **Hapus riwayat**.
10. Pada dialog konfirmasi, tekan **Batal** dahulu dan pastikan booking tetap ada.
11. Ulangi, tekan **Ya, hapus**. Pastikan booking hilang dari daftar.
12. Login dengan akun pengguna lain. Pastikan booking akun pertama tidak terlihat dan tidak dapat dihapus oleh akun kedua.

## F. Pengujian fitur sebagai admin

1. Logout dari akun pengguna.
2. Login memakai akun admin yang UID-nya terdaftar di koleksi `admins`.
3. Pastikan masuk ke halaman **Admin - Data Booking**.
4. Pastikan admin dapat melihat booking dari beberapa pengguna.
5. Ubah status booking dan pastikan status berubah.
6. Perluas salah satu booking, tekan **Hapus riwayat**, lalu pilih **Batal**. Pastikan data tetap ada.
7. Ulangi dan pilih **Ya, hapus**. Pastikan booking hilang dari daftar admin.
8. Buka ikon toko untuk mengelola katalog. Uji tambah layanan dengan URL gambar langsung (misalnya link Direct Link ImgBB), ubah layanan, lalu hapus layanan uji.
9. Pastikan foto preview muncul sebelum menekan Simpan.

Catatan: penghapusan booking bersifat permanen dari Firestore. Lakukan pengujian memakai data booking uji, bukan data transaksi yang masih dibutuhkan.

## G. Build dan hosting website agar dapat dibuka di perangkat lain

Firebase Hosting membuat website dapat dibuka melalui internet oleh pengguna dari laptop, Android, iPhone, tablet, dan perangkat lain yang memiliki browser modern serta koneksi internet. Pengguna tidak perlu menjalankan localhost atau memasang Flutter.

Di terminal project jalankan:

```powershell
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build web --release
firebase use zaraa-makeup
firebase deploy --only hosting
```

Jika rules juga berubah, deploy rules terlebih dahulu atau bersamaan:

```powershell
firebase deploy --only firestore:rules,hosting
```

Setelah deploy sukses, buka:

`https://zaraa-makeup.web.app`

Uji URL tersebut:
- Di Chrome laptop.
- Di Chrome Android.
- Di Safari iPhone atau browser perangkat lain.
- Dalam mode incognito/private untuk memastikan website dapat dibuka tanpa sesi admin.
- Buat booking uji dari akun pengguna dan periksa booking masuk ke akun admin.

Jika versi lama masih terlihat, lakukan hard refresh `Ctrl + Shift + R` atau buka tab incognito. Setiap perubahan kode setelah ini harus diikuti `flutter build web --release` dan `firebase deploy --only hosting` agar tampil di website online.

**Penting:** localhost hanya untuk pengujian di komputer sendiri. Bagikan alamat `https://zaraa-makeup.web.app` kepada pengguna, bukan `localhost:8080`.

## H. Build APK Android (tambahan jika diminta dosen)

Hubungkan HP Android dengan kabel USB, aktifkan Developer Options dan USB debugging, lalu izinkan komputer pada layar HP. Jalankan:

```powershell
flutter devices
flutter build apk --release
```

APK biasanya berada di:

`build\app\outputs\flutter-apk\app-release.apk`

Pindahkan APK ke HP dan instal. Jika Android meminta izin instalasi dari sumber ini, izinkan hanya untuk file APK yang kamu buat sendiri. Uji login, katalog, booking, riwayat, dan hapus riwayat.

## I. GitHub

1. Buat repository baru di https://github.com/ dengan nama `zaraa-makeup-flutter` dan pilih Public jika diminta repository publik.
2. Jangan centang pembuatan README jika folder project sudah memiliki README.
3. Di terminal project periksa:

```powershell
git status
git remote -v
```

4. Jika belum menjadi repository Git:

```powershell
git init
git branch -M main
```

5. Jika belum ada remote, ganti `USERNAME_GITHUB` dengan username GitHub milikmu:

```powershell
git remote add origin https://github.com/USERNAME_GITHUB/zaraa-makeup-flutter.git
```

Jika remote sudah ada, jangan menambahkan lagi. Periksa URL dengan `git remote -v`.

6. Commit dan push:

```powershell
git add .
git commit -m "Finalisasi fitur booking dan katalog Zaraa Makeup"
git push -u origin main
```

Jika project sudah memiliki commit dan remote, jangan mengulang `git init` atau menambahkan remote kedua. Lakukan `git add .`, `git commit`, dan `git push` saja.

Jangan memasukkan password, token, file keystore, atau file rahasia ke GitHub. `.gitignore` project mengabaikan folder build/cache dan file lokal sensitif. Jangan membuat commit palsu dengan tanggal mundur; buat commit sesuai pekerjaan nyata.

## J. Screenshot bukti yang perlu disiapkan

Simpan screenshot dengan nama berurutan di folder `Bukti_Screenshot`:

1. `SS01_Flutter_Version.png` — hasil `flutter --version`.
2. `SS02_Flutter_Analyze.png` — hasil `flutter analyze` tanpa error.
3. `SS03_Firestore_Rules.png` — deploy rules berhasil.
4. `SS04_Login_Register.png` — halaman login/daftar.
5. `SS05_Katalog_Pengguna.png` — katalog beserta foto.
6. `SS06_Detail_Layanan.png` — detail layanan.
7. `SS07_Keranjang.png` — keranjang dan total.
8. `SS08_Validasi_Checkout.png` — validasi form.
9. `SS09_Booking_Berhasil.png` — kode booking berhasil.
10. `SS10_Riwayat_Pengguna.png` — riwayat pengguna.
11. `SS11_Konfirmasi_Hapus_Pengguna.png` — dialog konfirmasi hapus.
12. `SS12_Riwayat_Setelah_Dihapus.png` — booking hilang.
13. `SS13_Admin_Data_Booking.png` — daftar booking admin.
14. `SS14_Admin_Ubah_Status.png` — perubahan status.
15. `SS15_Konfirmasi_Hapus_Admin.png` — dialog hapus dari admin.
16. `SS16_Admin_Katalog.png` — halaman kelola katalog.
17. `SS17_Tambah_Foto_Preview.png` — preview URL gambar.
18. `SS18_Edit_Layanan.png` — form edit layanan.
19. `SS19_Hapus_Layanan.png` — konfirmasi hapus layanan.
20. `SS20_Hosting_Web.png` — website online di `zaraa-makeup.web.app`.
21. `SS21_Web_Mobile.png` — website online dibuka di browser HP.
22. `SS22_Flutter_Test.png` — hasil `flutter test`.
23. `SS23_Build_APK.png` — hasil build APK release.
24. `SS24_GitHub.png` — repository dan file project.
25. `SS25_Readme.png` — README repository.

Ambil screenshot asli dari hasil pengujian. Jangan membuat atau mengedit screenshot seolah-olah fitur berhasil jika belum diuji.

## K. Penyusunan laporan PDF

Gunakan Microsoft Word. Atur kertas A4, Times New Roman 12, spasi 1,5, dan margin 3 cm. Ikuti batas halaman yang ditetapkan dosen; checklist project ini menyebut maksimal 15 halaman. Jangan menambahkan hasil pengujian yang belum dilakukan.

Susunan yang disarankan:

1. Sampul: judul aplikasi, nama, NIM, program studi, mata kuliah, dosen, universitas, tahun.
2. Kata pengantar (singkat) dan daftar isi.
3. BAB I Pendahuluan: latar belakang, rumusan masalah, tujuan, manfaat, batasan.
4. BAB II Analisis Kebutuhan: profil singkat Zaraa Makeup, aktor pengguna/admin, kebutuhan fungsional dan nonfungsional, perangkat dan software.
5. BAB III Perancangan: alur registrasi/login, katalog, keranjang, checkout, riwayat, pengelolaan booking admin; rancangan data Firestore; rancangan navigasi.
6. BAB IV Implementasi: Flutter, Provider, Firebase Authentication, Cloud Firestore, katalog berbasis URL gambar, booking, pengelolaan status, fitur hapus riwayat pengguna dan admin, Firebase Hosting.
7. BAB V Pengujian: metode black-box dan minimal 5 test case. Cantumkan langkah, hasil yang diharapkan, hasil aktual, dan status berhasil/gagal berdasarkan pengujian nyata. Sertakan screenshot terpilih.
8. BAB VI Penutup: kesimpulan dan saran.
9. Daftar pustaka dan lampiran: tautan GitHub, URL hosting, tautan video, screenshot tambahan bila diperlukan.

Contoh tabel black-box yang dapat diisi:

| No | Fitur | Skenario | Hasil yang diharapkan | Hasil aktual | Status |
|---|---|---|---|---|---|
| 1 | Login | Email/password benar | Pengguna masuk sesuai peran | Isi setelah uji | Berhasil/Gagal |
| 2 | Checkout | Form wajib kosong | Validasi tampil | Isi setelah uji | Berhasil/Gagal |
| 3 | Booking | Data valid dikirim | Booking tersimpan di Firestore | Isi setelah uji | Berhasil/Gagal |
| 4 | Hapus pengguna | Pengguna hapus booking miliknya | Booking hilang dari riwayatnya | Isi setelah uji | Berhasil/Gagal |
| 5 | Keamanan | Pengguna A mencoba mengakses booking B | A tidak dapat membaca/menghapus booking B | Isi setelah uji | Berhasil/Gagal |
| 6 | Hapus admin | Admin hapus booking uji | Booking hilang dari data admin | Isi setelah uji | Berhasil/Gagal |
| 7 | Hosting | Buka URL web dari browser HP | Website dapat dibuka dan login | Isi setelah uji | Berhasil/Gagal |

Simpan dokumen Word, lalu File > Save As/Export > PDF. Buka PDF hasil ekspor untuk memeriksa halaman, gambar, tabel, dan tautan.

## L. Video demonstrasi dan folder pengumpulan

Rekam video 7–12 menit (ikuti ketentuan dosen) yang menunjukkan:
1. Perkenalan nama dan aplikasi.
2. Login/daftar pengguna.
3. Melihat katalog dan foto.
4. Menambah layanan ke keranjang dan checkout.
5. Melihat riwayat dan menghapus booking pengguna.
6. Login admin, melihat booking, mengubah status, dan menghapus booking.
7. Mengelola katalog.
8. Membuka website hasil hosting.
9. Menampilkan repository GitHub.

Folder akhir yang disarankan:

```text
PENGUMPULAN_ZARAA_MAKEUP/
├── Laporan_Zaraa_Makeup.pdf
├── Source_Code_Zaraa_Makeup.zip
├── APK_Zaraa_Makeup.apk
├── Bukti_Screenshot/
└── Link_Pengumpulan.txt
```

Isi `Link_Pengumpulan.txt` dengan URL hosting, URL GitHub, tautan video, dan tautan APK jika diunggah. Periksa ulang semua link sebelum mengumpulkan.

## M. Checklist final

- [ ] `flutter analyze` selesai tanpa error.
- [ ] `flutter test` lulus.
- [ ] Firestore Rules berhasil di-deploy.
- [ ] Akun pengguna dan admin sudah diuji.
- [ ] Pengguna hanya dapat menghapus booking miliknya.
- [ ] Admin dapat menghapus booking sesuai kewenangannya.
- [ ] Foto katalog tampil di web online.
- [ ] Website dapat dibuka dari browser perangkat lain.
- [ ] APK release berhasil dibuat dan diuji jika diminta.
- [ ] GitHub berisi source code dan README.
- [ ] Laporan PDF sesuai format dan batas halaman dosen.
- [ ] Video demonstrasi dan semua tautan siap.
