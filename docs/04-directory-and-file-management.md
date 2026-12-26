# 04 - Directory and File Management

## Tujuan
Mengorganisasi direktori dan mendemonstrasikan cp, mv, rm.

## Command Lengkap
```bash
mkdir -p ~/LabAwal
cd ~/LabAwal
mkdir "Tugas Kelas X" "Tugas Kelas XI" "baru" "baru (3)" "Foto Acara"
touch "Tugas Kelas X/tugas_jaringan.txt"
touch "Tugas Kelas XI/tugas_linux.txt"
touch "baru/catatan.txt"
touch "baru (3)/dokumen_baru.txt"
touch "Foto Acara/foto_kegiatan.txt"
tree ~/LabAwal
```

Struktur SharedLab:
```bash
cd ~
mkdir SharedLab
cd SharedLab
mkdir -p Kelas-X/Kelompok-{1,2,3}
mkdir -p Kelas-XI/Kelompok-{1,2,3}
mkdir -p Kelas-XII/Kelompok-{1,2,3}
```

BACA-SAYA.txt dibuat dengan heredoc. Sample documents dibuat dengan touch dan echo.

Demonstrasi:
```bash
mkdir Backup
cp Kelas-X/Kelompok-1/tugas-jaringan.txt Backup/
mv Backup/tugas-jaringan.txt Kelas-X/Kelompok-2/
touch Backup/file-sementara.txt
rm Backup/file-sementara.txt
```

## Analisis
- `cp` menyalin file tanpa menghilangkan sumber.
- `mv` memindahkan file.
- `rm` menghapus file yang tidak diperlukan.

Struktur awal (LabAwal) berantakan: nama folder tidak konsisten, spasi, duplikasi.

## Kesimpulan
Struktur SharedLab terorganisir per kelas dan kelompok.
EOF