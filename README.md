# Modal Grab

Tracker Pendapatan Grab dan Saldo Modal, dibungkus jadi APK dengan Capacitor.
Istilah ada di `CONTEXT.md` di folder induk. Data disimpan lokal di HP (lihat ADR 0001).

## Membuat APK

1. Buat repositori GitHub **private** kosong, lalu unggah isi folder ini ke cabang `main`.
2. Buka tab **Actions**, pilih **Build APK**, klik **Run workflow** (atau cukup push ke `main`).
3. Setelah selesai (sekitar 5-10 menit), buka run-nya dan unduh artefak **modal-grab-apk**.
4. Ekstrak zip-nya, kirim `app-debug.apk` ke HP, lalu install (izinkan "install dari sumber ini").

## Memperbarui

APK baru bisa dipasang di atas yang lama tanpa menghapus data, karena semua build memakai kunci yang sama
(`signing/debug.keystore`). Jangan hapus aplikasinya sebelum mengekspor cadangan.
Repositori harus tetap private karena kunci itu ikut tersimpan di dalamnya.

## Struktur

- `www/index.html`: seluruh aplikasi (logika, tampilan, font Ubuntu tersemat).
- `scripts/prepare-android.sh`: memasang ikon, kunci, dan nomor versi setelah proyek Android dibuat.
- `resources/android/res`: ikon peluncur.
- `.github/workflows/build-apk.yml`: alur build.
