# 01 - Project Overview

## Tujuan Praktik
Membuat sistem penyimpanan bersama berdasarkan kelas dan kelompok dengan pengaturan kepemilikan dan permission Linux.

## Permasalahan Awal
File tugas dan dokumentasi kegiatan berantakan, seluruh pengguna memiliki akses terlalu bebas (permission 777).

## Lingkungan
- Ubuntu WSL 2
- Bash, Linux filesystem, user management, file/directory permissions
- Git dan GitHub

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