# Flutter 3awan Cafe & Resto App

Aplikasi Flutter ini merupakan aplikasi kasir sederhana untuk cafe atau restoran bernama **3awan Cafe & Resto**. Aplikasi ini memungkinkan pengguna untuk melihat daftar menu dan menambahkan pesanan ke keranjang.

## Fitur Utama

- Menampilkan daftar menu dengan informasi:
  - Nama menu
  - Harga
  - Gambar menu
- Menambahkan menu ke keranjang
- Mengubah jumlah pesanan di keranjang (tambah / kurang)
- Menampilkan total harga pesanan
- Pilihan metode pembayaran:
  - Tunai
  - QRIS
- Clean dan modern UI dengan Flutter

## Struktur Folder
<img width="482" height="229" alt="image" src="https://github.com/user-attachments/assets/961890fc-b52e-49fd-87a4-a9b0bd4c8218" />

## Teknologi yang Digunakan

- Flutter
- Dart
- Provider (state management)
- HTTP (API requests)

## Cara Menjalankan Aplikasi

Clone repository:

```bash
git clone https://github.com/Faiz-bot-maker/flutter-3awan-cafe.git
cd flutter-3awan-cafe

Install dependencies:
flutter pub get

Jalankan aplikasi di emulator atau perangkat fisik:
flutter run
Build APK

Untuk membuild APK release:
flutter build apk --release
APK akan tersedia di: build/app/outputs/flutter-apk/app-release.apk

Catatan :
Fitur transaksi (menyimpan ke database) belum diimplementasikan. Aplikasi hanya mendukung pemilihan menu dan pembayaran secara simulasi.

UI sudah responsive dan dapat digunakan di berbagai ukuran layar.
