# 07 - Practical Analysis

## Analisis Struktur Awal

Direktori `~/LabAwal` menunjukkan ketidakteraturan: nama folder tidak konsisten (`baru`, `baru (3)`), tidak ada pemisahan per kelompok, file tersebar.

## Analisis Struktur Akhir

SharedLab memiliki struktur per kelas dan kelompok, memudahkan identifikasi pemilik file dan pembatasan akses.

## Analisis Permission

- 777 (awal) tidak aman karena semua pengguna dapat menulis dan menghapus.
- 755 pada direktori memungkinkan traversal tanpa izin menulis bagi non-owner.
- 644 pada file memungkinkan baca tanpa modifikasi bagi non-owner.

## Analisis Ownership

Folder kelompok dimiliki oleh akun kelompok masing-masing; direktori utama tetap milik administrator. Ini memastikan setiap kelompok memiliki kontrol penuh atas foldernya.

## Kesimpulan Analisis

Konfigurasi permission dan ownership yang diterapkan sesuai kebutuhan skenario laboratorium.
EOF