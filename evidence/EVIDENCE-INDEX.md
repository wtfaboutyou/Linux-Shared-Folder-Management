# Evidence Index

Dokumen ini mencatat klasifikasi berdasarkan pemeriksaan visual setiap gambar. Pemeriksaan ini tidak menggantikan verifikasi teknis terhadap sistem Linux.

## Ringkasan Audit

| Keterangan | Jumlah |
|---|---:|
| Gambar sumber unik ditemukan | 15 |
| Gambar diklasifikasikan ke kompetensi | 13 |
| Gambar di `review-needed` | 2 |
| Duplikat tangkapan layar (konten identik) | 0 |
| Asli yang dipertahankan di `screenshots/` | 15 |
| Salinan arsip di `incoming/` | 15 |

Setiap file sumber dipertahankan tanpa perubahan di `evidence/screenshots/` dan disalin ke `evidence/incoming/`. Satu salinan kerja ditempatkan di folder kompetensi atau `review-needed`. Salinan lintas-folder yang identik merupakan arsip/hasil klasifikasi, bukan tangkapan layar duplikat.

## Tabel Mapping Bukti

| No. | Filename | Part | Competency | Command/Content | Status |
|---:|---|---|---|---|---|
| 1 | `01-apt-update-results.png` | Part 1 | C3 | `sudo apt update`; metadata repositori dan jumlah paket yang dapat di-upgrade | Verified visually |
| 2 | `02-apt-upgrade-output-incomplete.png` | Part 1 | C3 | `sudo apt upgrade -y`; daftar paket terlihat, tetapi hasil akhir terpotong | Partially readable |
| 3 | `03-environment-and-basic-commands.png` | Part 1 | C1/C3 | `whoami`, `pwd`, `hostname`, `ls`, `ls -l`, `ls -la`, `sudo apt install tree -y` | Verified visually |
| 4 | `04-labawal-creation-and-tree.png` | Part 1 / Part 2 | C1/C2 | `mkdir`, `touch`, `tree ~/LabAwal`; struktur LabAwal terlihat | Verified visually |
| 5 | `05-sharedlab-directory-check.png` | Part 1 | C1 | `mkdir SharedLab`, `cd`, `pwd`, `ls -la`; SharedLab kosong | Verified visually |
| 6 | `06-baca-saya-creation-and-cat.png` | Part 2 | C2/C3 | Pembuatan `BACA-SAYA.txt`, `cat`, serta perintah `touch` | Verified visually |
| 7 | `07-class-group-tree-structure.png` | Part 2 | C2 | `echo`, `tree`; struktur kelas dan kelompok serta file contoh | Verified visually |
| 8 | `08-cp-mv-rm-operations.png` | Part 2 | C2 | `cp`, `mv`, `rm`; percobaan awal memakai `Backup` gagal, lalu operasi dengan `backup` terlihat | Verified visually |
| 9 | `09-final-structure-and-find.png` | Part 2 | C2/C3 | `tree`, `find . -type f`; struktur akhir dan daftar file terlihat | Verified visually |
| 10 | `10-adduser-prompts.png` | Part 3 | User Management | Prompt `sudo adduser kelompok1` dan `kelompok2`; tahap interaktif terlihat | Verified visually |
| 11 | `11-user-creation-and-id-verification.png` | Part 3 | User Management | Penyelesaian `adduser kelompok3`; `id kelompok1/2/3` menampilkan UID/GID | Verified visually |
| 12 | `12-initial-permission-777-and-chown.png` | Part 3 | C4 | `chmod -R 777`, `ls -ld`, `ls -l`, dan perintah `chown` | Verified visually |
| 13 | `13-permission-chmod-and-stat-verification.png` | Part 3 | C4 | `chmod 755/644`, `ls -ld`, `stat`; permission dan ownership terlihat | Verified visually |
| 14 | `14-final-sharedlab-tree-and-list.png` | Part 2 | C2/C4 | `tree`, `ls -l`; struktur SharedLab dan permission direktori tingkat atas terlihat | Verified visually |
| 15 | `15-group-membership-clarification.png` | Review | Belum dipastikan | `groups siswa1` sampai `siswa6`; nama sistem dan akun berbeda dari praktik SharedLab | Needs clarification |

## Catatan Review

- Screenshot `02-apt-upgrade-output-incomplete.png` memperlihatkan command dan sebagian output, tetapi terpotong sebelum hasil akhir. Jangan gunakan sebagai bukti bahwa upgrade selesai; minta screenshot pengganti yang menampilkan hasil akhir.
- Screenshot `15-group-membership-clarification.png` menampilkan `Linux-Group-Assignment-System` dan akun `siswa1`–`siswa6` dengan grup `kelompok_a`–`kelompok_c`, bukan akun `kelompok1`–`kelompok3` pada praktik ini. Screenshot tetap dipertahankan, tetapi perlu konfirmasi sebelum dikaitkan ke dokumentasi SharedLab.
- Screenshot operasi `cp`, `mv`, dan `rm` menampilkan kegagalan percobaan awal dengan kapitalisasi `Backup`, kemudian perintah yang menggunakan `backup` dan hasil listing. Dokumentasi mencatat keduanya dan tidak menghilangkan kegagalan awal.
- C3 menggunakan beberapa bukti yang juga relevan untuk C1/C2. Dokumentasi merujuk ke file yang sama; tidak ada salinan tambahan hanya untuk membuat duplikasi bukti.

## Struktur Folder

```text
evidence/
├── incoming/                       # 15 salinan arsip nama-asli
├── part-1-basic-commands/           # apt update
├── part-1-directory-navigation/     # lingkungan, LabAwal, SharedLab
├── part-2-file-management/          # file, struktur, cp/mv/rm, find
├── part-3-permission-management/   # permission dan ownership
├── part-3-user-management/          # adduser dan id
├── review-needed/                  # output terpotong dan konteks belum pasti
└── screenshots/                    # 15 file sumber asli, tidak diubah
```
