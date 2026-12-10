# Struk Bensin Eceran

Aplikasi Flutter untuk mencetak struk bensin eceran (pertalite/pertamax/DEX)
beserta riwayat transaksi di SQLite dan fitur cetak ulang (reprint).

## Fitur

- Formulir semua fields dapat diedit: nama/alamat/telp toko, tanggal-jam,
  receipt no, pump no, grade, harga per liter, nominal uang, dan vehicle no.
- Volume otomatis dihitung dari `Nominal / Unit Price` dan dibulatkan 2 desimal.
- Tanggal & jam: switch "Gunakan Waktu Saat Ini (Otomatis)"; bila dimatikan,
  `showDatePicker` dan `showTimePicker` untuk input manual.
- Receipt No otomatis nomor urut terakhir, dapat diubah manual.
- Grade dropdown PERTALITE/PERTAMAX/DEX atau pilihan "Lainnya..." untuk input manual.
- Simpan transaksi beserta snapshot header toko saat itu ke SQLite.
- Cetak ulang (reprint) dari riwayat dengan format dan data transaksi yang sama.
- Printer thermal WiFi/Ethernet melalui TCP port 9100 dan protokol ESC/POS,
  memakai `esc_pos_utils_plus` dengan `Generator.row()` untuk baris tabel.
- Contoh struk cetak cepat dari halaman Pengaturan.
- Unit test untuk kalkulasi volume, nomor receipt, dan format teks struk.

## Menjalankan

Dengan Flutter SDK terpasang:

```bash
flutter pub get
flutter run
```

Atau build APK:

```bash
flutter build apk --release --split-per-abi
```

APK hasilnya ada di:

- `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`
- `build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk`
- `build/app/outputs/flutter-apk/app-x86_64-release.apk`

## Setup printer

1. Masukkan IP printer thermal WiFi di **Pengaturan → Printer Thermal WiFi**
   (default port 9100).
2. Tekan **Cetak contoh struk** untuk menguji koneksi.
3. Isi formulir lalu tekan **Cetak & Simpan Struk**.

Printer perlu mendukung ESC/POS dan kertas 80 mm. Aplikasi mengirim byte
ESC/POS langsung ke printer melalui socket TCP, jadi printer harus berada di
jaringan yang sama dengan perangkat. Cetak Bluetooth/USB belum disertakan;
untuk itu diperlukan plugin printer tambahan.

## Riwayat dan reprint

Setiap transaksi disimpan di SQLite (`receipts`) dengan lengkap header toko,
tanggal-jam, grade, volume, harga, nominal, dan vehicle no. Halaman
**Riwayat** menampilkan transaksi terbaru; ikon print mencetak ulang transaksi
tersebut dengan datanya sendiri (bukan formulir yang sedang diketik), dan ikon
hapus menghapus transaksi setelah konfirmasi.

Nomor receipt tersimpan di tabel `settings` (`last_receipt_no`), sehingga nomor
berlanjut antar sesi aplikasi.

## Build CI/CD

Workflow `.github/workflows/build.yml` berjalan saat push ke `main`, pull
request, dan manual (`workflow_dispatch`). Langkahnya:

1. `flutter analyze`
2. `flutter test`
3. `flutter build apk --release --split-per-abi`
4. Upload APK tiap ABI sebagai artifact GitHub Actions.

Alur lokal scaffold Android (jika folder `android/` belum ada) dapat dijalankan
dengan:

```bash
flutter create --platforms=android --project-name strukbensin --org com.s5kw3 .
```

## Struktur

```
lib/
  main.dart
  data/database_helper.dart
  models/
  screens/
  services/receipt_builder.dart
  services/thermal_printer.dart
  utils/
test/
  calculation_test.dart
  receipt_no_test.dart
  receipt_text_test.dart
.github/workflows/build.yml
android/          (suntikan Android project Flutter; biasanya dibuat oleh flutter create)
```
