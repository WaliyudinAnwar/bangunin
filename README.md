# Bangunin

Alarm berbasis jarak: HP berbunyi saat Anda mendekati tujuan, misalnya 1 km sebelum Stasiun Jatinegara.
Semua berjalan di HP: tanpa server, tanpa akun, tanpa API berbayar.

- Rencana lengkap: dokumen "Rencana Aplikasi Alarm Berbasis Jarak" di proyek Claude.
- Desain UI: kanvas "Desain UI Alarm Jarak".

## Status

Milestone 1 (inti Android), tahap pertama:

- [x] Proyek Flutter, tema oranye, font Plus Jakarta Sans
- [x] Model pemicu dan aturan evaluasi (hari, jam aktif lewat tengah malam, jeda, sekali jalan, bertahap)
- [x] Kasus uji bersama `test/fixtures/rule_cases.json` untuk Dart, Swift, dan Kotlin
- [x] Database lokal (drift) dan `triggers.json` untuk dibaca kode native
- [x] Layar Beranda, Atur pemicu (jarak bisa diketik manual 100 m–50 km), Pilih tujuan (stasiun KRL dan peta)
- [ ] Daftar stasiun lengkap dari OpenStreetMap (jalankan workflow "Perbarui daftar stasiun KRL")
- [ ] Modul Kotlin: geofence, alarm layar penuh, uji alarm
- [ ] Alur izin

## Menjalankan

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter run
```

## Lisensi data

Peta dan data stasiun © kontributor OpenStreetMap (ODbL). Font Plus Jakarta Sans: SIL Open Font License (`assets/fonts/OFL.txt`).
