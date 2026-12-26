# 02 - Directory Navigation

## Tujuan

Memahami navigasi direktori dasar Linux sebelum melakukan administrasi penyimpanan.

## Step 1 — Memeriksa Identitas Pengguna

**Tujuan:** Mengetahui akun yang sedang aktif karena hak akses file bergantung pada identitas pengguna.

**Command:**

```bash
whoami
```

**Penjelasan:** `whoami` menampilkan nama pengguna efektif dari sesi terminal saat ini. Linux menggunakan UID untuk menentukan hak akses, tetapi `whoami` menyajikan nama yang lebih mudah dibaca.

**Hasil Praktik (aktual):**

```
lenovo
```

**Analisis:** Pengguna aktif adalah `lenovo`, yaitu akun administrator yang digunakan untuk menjalankan praktik. Akun ini memiliki akses sudo.

**Alasan Penggunaan:** Sebelum membuat direktori dan mengatur permission, administrator perlu memastikan sesi berjalan pada akun yang memiliki hak akses yang sesuai.

**Kesimpulan:** Identitas pengguna aktif terverifikasi sebagai `lenovo`.

## Step 2 — Memeriksa Working Directory

**Tujuan:** Memastikan lokasi direktori kerja saat ini agar command selanjutnya dijalankan pada tempat yang benar.

**Command:**

```bash
pwd
```

**Penjelasan:** `pwd` (print working directory) menampilkan path absolut direktori kerja saat ini. Linux bekerja berdasarkan lokasi aktual, sehingga mengetahui posisi sangat penting sebelum membuat atau mengubah file.

**Hasil Praktik (aktual):**

```
/home/lenovo
```

**Analisis:** Direktori kerja awal berada pada home directory pengguna `lenovo`.

**Alasan Penggunaan:** Praktik membutuhkan pembuatan direktori di lokasi yang konsisten, yaitu `~/SharedLab`.

**Kesimpulan:** Lokasi awal terverifikasi.

## Step 3 — Memeriksa Hostname

**Tujuan:** Mengidentifikasi mesin Linux yang sedang digunakan.

**Command:**

```bash
hostname
```

**Penjelasan:** `hostname` menampilkan nama host sistem. Pada Ubuntu WSL, nama host biasanya mengikuti nama komputer Windows atau konfigurasi WSL.

**Hasil Praktik (aktual):**

```
(lenovo)
```

**Analisis:** Nama host sesuai dengan environment WSL yang digunakan.

**Alasan Penggunaan:** Membantu memastikan praktik dilakukan pada environment yang tepat.

**Kesimpulan:** Environment Ubuntu WSL terverifikasi.
EOF