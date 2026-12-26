# 06 - Linux Permissions

## Tujuan

Mengatur ownership dan permission folder/file agar akses sesuai kelompok.

## Step 1 — Demonstrasi Permission Tidak Aman (777)

**Tujuan:** Menunjukkan kondisi awal yang terlalu terbuka.

**Command:**

```bash
cd ~/SharedLab
sudo chmod -R 777 Kelas-X Kelas-XI Kelas-XII
ls -ld Kelas-X/Kelompok-1
ls -l Kelas-X/Kelompok-1
```

**Penjelasan:**
- Permission Linux terdiri dari read (r), write (w), execute (x) untuk tiga kategori: owner, group, others.
- Angka 7 = rwx (4+2+1). 777 berarti semua kategori memiliki rwx.
- `-R` menerapkan perubahan secara rekursif.

**Analisis:** 777 memberikan izin penuh kepada semua pengguna, termasuk menulis dan menghapus file milik orang lain. Untuk folder bersama, ini tidak aman.

## Step 2 — Mengatur Ownership

**Command:**

```bash
sudo chown "$USER":"$USER" . BACA-SAYA.txt Kelas-X Kelas-XI Kelas-XII
sudo chown -R kelompok1:kelompok1 Kelas-X/Kelompok-1 Kelas-XI/Kelompok-1 Kelas-XII/Kelompok-1
sudo chown -R kelompok2:kelompok2 Kelas-X/Kelompok-2 Kelas-XI/Kelompok-2 Kelas-XII/Kelompok-2
sudo chown -R kelompok3:kelompok3 Kelas-X/Kelompok-3 Kelas-XI/Kelompok-3 Kelas-XII/Kelompok-3
```

**Penjelasan:**
- `chown owner:group target`: mengubah kepemilikan.
- `-R`: rekursif.
- Direktori utama dan BACA-SAYA.txt tetap milik administrator (`lenovo`).
- Setiap folder kelompok dimiliki oleh akun kelompok yang sesuai.

## Step 3 — Mengatur Permission Direktori

**Command:**

```bash
sudo find Kelas-X Kelas-XI Kelas-XII -type d -exec chmod 755 {} +
```

**Penjelasan:**
- `find ... -type d`: mencari semua direktori.
- `-exec chmod 755 {} +`: menjalankan chmod 755 pada setiap direktori yang ditemukan; `{} +` mengelompokkan argumen untuk efisiensi.
- 755 = rwxr-xr-x: owner dapat baca/tulis/traversal, group dan others hanya baca/traversal.

## Step 4 — Mengatur Permission File

**Command:**

```bash
sudo find Kelas-X Kelas-XI Kelas-XII -type f -exec chmod 644 {} +
sudo chmod 644 BACA-SAYA.txt
sudo chmod 755 .
```

**Penjelasan:**
- `-type f`: hanya file reguler.
- 644 = rw-r--r--: owner dapat baca/tulis, group dan others hanya baca.
- File biasa tidak memerlukan execute permission.
- Direktori memerlukan execute permission agar dapat ditelusuri (traversal).

**Tabel Permission:**

| Permission | Owner | Group | Others |
|---|---|---|---|
| 755 | rwx | r-x | r-x |
| 644 | rw- | r-- | r-- |

## Step 5 — Verifikasi

**Command:**

```bash
ls -ld .
ls -ld Kelas-X Kelas-XI Kelas-XII
ls -ld Kelas-X/Kelompok-* Kelas-XI/Kelompok-* Kelas-XII/Kelompok-*
ls -l Kelas-X/Kelompok-1/
ls -l Kelas-X/Kelompok-2/
ls -l Kelas-X/Kelompok-3/
stat -c '%A %a %U:%G %n' Kelas-X/Kelompok-*
stat -c '%A %a %U:%G %n' Kelas-X/Kelompok-1/tugas-jaringan.txt
cd ~/SharedLab
tree
ls -l
```

**Hasil Praktik (aktual):**

```
drwxr-xr-x 755 lenovo:lenovo .
drwxr-xr-x 755 lenovo:lenovo Kelas-X
drwxr-xr-x 755 kelompok1:kelompok1 Kelas-X/Kelompok-1
drwxr-xr-x 755 kelompok2:kelompok2 Kelas-X/Kelompok-2
drwxr-xr-x 755 kelompok3:kelompok3 Kelas-X/Kelompok-3
-rw-r--r-- 644 kelompok1:kelompok1 Kelas-X/Kelompok-1/tugas-jaringan.txt
```

**Analisis:** Ownership dan permission sesuai konfigurasi yang diharapkan. Folder kelompok dimiliki oleh akun kelompok masing-masing, file reguler 644, direktori 755.

## Kesimpulan

Permission akhir sesuai konfigurasi yang diharapkan dan terverifikasi dengan `ls` dan `stat`.
EOF