# 01 - Project Overview

## Latar Belakang

Sebuah laboratorium komputer sekolah menggunakan satu komputer Linux sebagai tempat penyimpanan file bersama. File tugas dari kelas berbeda tersimpan dalam satu lokasi tanpa pengelompokan yang jelas, penamaan direktori tidak konsisten (`baru`, `baru (3)`), tidak ada pemisahan per kelompok, seluruh pengguna memiliki akses terlalu bebas, dan belum tersedia petunjuk penggunaan.

## Tujuan Praktik

1. Membuat struktur direktori terorganisasi berdasarkan kelas dan kelompok.
2. Mempraktikkan navigasi direktori menggunakan terminal Linux.
3. Mempraktikkan pembuatan, penyalinan, pemindahan, dan penghapusan file.
4. Membuat akun Linux untuk masing-masing kelompok.
5. Mengatur kepemilikan file dan direktori.
6. Menerapkan permission sesuai kebutuhan.
7. Membuat dokumentasi penggunaan sistem melalui BACA-SAYA.txt.

## Lingkungan

| Komponen | Keterangan |
|---|---|
| Operating System | Ubuntu WSL 2 |
| Shell | Bash |
| Filesystem | Linux filesystem |
| User Management | adduser, id, chown |
| Permission | chmod, ls, stat |
| Directory Management | mkdir, cd, tree, find |
| File Management | touch, cp, mv, rm, cat, echo |
| Version Control | Git |
| Documentation | Markdown |

## Struktur Akhir SharedLab

```
SharedLab/
├── BACA-SAYA.txt
├── Kelas-X/{Kelompok-1,2,3}
├── Kelas-XI/{Kelompok-1,2,3}
├── Kelas-XII/{Kelompok-1,2,3}
└── backup
```

## Konfigurasi Akhir

| Objek | Permission | Owner |
|---|---|---|
| SharedLab | 755 | lenovo:lenovo |
| Kelas-X/XI/XII | 755 | lenovo:lenovo |
| Kelompok-* | 755 | kelompokN:kelompokN |
| File reguler | 644 | sesuai kelompok |
| BACA-SAYA.txt | 644 | lenovo:lenovo |

## Kesimpulan

Struktur direktori terorganisir per kelas dan kelompok, ownership dan permission diterapkan sesuai akun.
EOF