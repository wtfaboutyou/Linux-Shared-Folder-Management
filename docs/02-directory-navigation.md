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

**Analisis:** Screenshot praktik menampilkan hostname `LAPTOP-3QDQ3LUP`.

**Alasan Penggunaan:** Membantu memastikan praktik dilakukan pada environment yang tepat.

**Kesimpulan:** Environment Ubuntu WSL terverifikasi.

## Bukti Pendukung (Evidence)

### 03 — Pemeriksaan Identitas, Navigasi, dan Perintah Dasar

![Pemeriksaan identitas, direktori kerja, listing, dan instalasi tree](../evidence/part-1-directory-navigation/03-environment-and-basic-commands.png)

**Caption:** Pemeriksaan akun, lokasi kerja, isi home directory, dan ketersediaan `tree`.

**Command yang terlihat:** `whoami`, `pwd`, `hostname`, `ls`, `ls -l`, `ls -la`, `sudo apt install tree -y`

**Analisis Output:** Terminal menampilkan pengguna `lenovo`, direktori `/home/lenovo`, hostname `LAPTOP-3QDQ3LUP`, serta listing home. Output instalasi menyatakan `tree` sudah versi terbaru.

**Hubungan dengan Tujuan Praktik:** Mengonfirmasi lokasi dan akun sebelum menavigasi serta mengelola direktori.

### 04 — Pemeriksaan Struktur LabAwal

![Pembuatan dan tree LabAwal](../evidence/part-1-directory-navigation/04-labawal-creation-and-tree.png)

**Caption:** Pembuatan direktori simulasi LabAwal dan pemeriksaan strukturnya.

**Command yang terlihat:** `mkdir`, `cd`, `touch`, `tree ~/LabAwal`

**Analisis Output:** `tree` menampilkan lima direktori dan lima file yang tersebar di LabAwal dengan nama direktori yang belum konsisten.

**Hubungan dengan Tujuan Praktik:** Menunjukkan kondisi direktori yang diperiksa sebelum pengorganisasian.

### 05 — Pemeriksaan Direktori SharedLab

![Lokasi dan isi awal SharedLab](../evidence/part-1-directory-navigation/05-sharedlab-directory-check.png)

**Caption:** Konfirmasi lokasi dan kondisi awal direktori SharedLab.

**Command yang terlihat:** `mkdir SharedLab`, `cd SharedLab`, `pwd`, `ls -la`

**Analisis Output:** `pwd` menunjukkan `/home/lenovo/SharedLab`; `ls -la` menampilkan direktori kosong dengan entry `.` dan `..`.

**Hubungan dengan Tujuan Praktik:** Memastikan lokasi yang benar sebelum membuat struktur kelas dan kelompok.

EOF