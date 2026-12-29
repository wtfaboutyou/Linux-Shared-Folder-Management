# 04 - File and Directory Management

## Tujuan

Mengorganisasi direktori berantakan menjadi struktur SharedLab dan mendemonstrasikan operasi file dasar.

## Bagian A — Simulasi Direktori Awal (LabAwal)

**Tujuan:** Membuat simulasi kondisi direktori yang berantakan untuk dianalisis.

**Command:**

```bash
mkdir -p ~/LabAwal
cd ~/LabAwal
mkdir "Tugas Kelas X"
mkdir "Tugas Kelas XI"
mkdir "baru"
mkdir "baru (3)"
mkdir "Foto Acara"
touch "Tugas Kelas X/tugas_jaringan.txt"
touch "Tugas Kelas XI/tugas_linux.txt"
touch "baru/catatan.txt"
touch "baru (3)/dokumen_baru.txt"
touch "Foto Acara/foto_kegiatan.txt"
tree ~/LabAwal
```

**Penjelasan:**
- `mkdir -p`: membuat direktori beserta parent-nya jika belum ada.
- Tanda kutip ganda digunakan karena nama direktori mengandung spasi; tanpa kutip, Bash akan menganggap setiap kata sebagai argumen terpisah.
- `touch`: membuat file kosong atau memperbarui timestamp.
- `tree`: memvisualisasikan struktur.

**Hasil Praktik (aktual):**

```
/home/lenovo/LabAwal
├── Foto Acara
│   └── foto_kegiatan.txt
├── Tugas Kelas X
│   └── tugas_jaringan.txt
├── Tugas Kelas XI
│   └── tugas_linux.txt
├── baru
│   └── catatan.txt
└── baru (3)
    └── dokumen_baru.txt
```

**Analisis:** Nama folder tidak konsisten (`baru`, `baru (3)`), tidak ada pemisahan per kelompok, penamaan file kurang deskriptif. Situasi ini menyulitkan identifikasi pemilik dan pengelolaan dokumen.

## Bagian B — Membuat SharedLab

**Command:**

```bash
cd ~
mkdir SharedLab
cd SharedLab
pwd
ls -la
```

**Penjelasan:** Simbol `~` merujuk ke home directory pengguna aktif (`/home/lenovo`). SharedLab dibuat sebagai direktori terpisah agar tidak bercampur dengan file pribadi lain.

**Hasil Praktik (aktual):** Direktori SharedLab kosong, hanya berisi `.` dan `..`.

## Bagian C — Membuat Struktur Kelas dan Kelompok

**Command:**

```bash
cd ~/SharedLab
mkdir -p Kelas-X/Kelompok-{1,2,3}
mkdir -p Kelas-XI/Kelompok-{1,2,3}
mkdir -p Kelas-XII/Kelompok-{1,2,3}
tree
```

**Penjelasan:**
- `mkdir -p`: membuat direktori nested tanpa error jika parent sudah ada.
- Brace expansion `{1,2,3}` membuat tiga direktori sekaligus untuk setiap kelas.
- Struktur per kelas dan kelompok memudahkan pengelolaan dokumen dan pembatasan akses.

## Bagian D — Membuat BACA-SAYA.txt

**Command:**

```bash
cat > BACA-SAYA.txt <<'EOF'
PANDUAN PENGGUNAAN SHARED LAB

Selamat datang di SharedLab.

Aturan penyimpanan:
1. Simpan file sesuai kelas masing-masing.
2. Gunakan folder kelompok yang sudah disediakan.
3. Gunakan nama file yang jelas dan mudah dikenali.
4. Jangan mengubah atau menghapus file kelompok lain.
5. Simpan dokumentasi kegiatan di folder yang sesuai.
6. Hubungi administrator jika mengalami masalah akses.

SharedLab - Sistem Penyimpanan Bersama Lab Sekolah
EOF
cat BACA-SAYA.txt
```

**Penjelasan:**
- `cat > file`: redirection output ke file (menimpa jika ada).
- Heredoc `<<'EOF'`: membaca input hingga delimiter `EOF`; tanda kutip pada `EOF` mencegah ekspansi variabel.
- `cat` tanpa redirection membaca dan menampilkan isi file.

## Bagian E — Membuat File Contoh

**Command:**

```bash
touch Kelas-X/Kelompok-1/tugas-jaringan.txt
touch Kelas-X/Kelompok-2/laporan-linux.txt
touch Kelas-X/Kelompok-3/dokumentasi.txt
echo "Dokumentasi praktik jaringan Kelompok 1" > Kelas-X/Kelompok-1/tugas-jaringan.txt
echo "Laporan praktik Linux Kelompok 2" > Kelas-X/Kelompok-2/laporan-linux.txt
echo "Dokumentasi kegiatan Kelompok 3" > Kelas-X/Kelompok-3/dokumentasi.txt
tree
```

**Penjelasan:** `echo` menulis teks ke stdout; operator `>` mengarahkan output ke file. File contoh ditempatkan pada direktori kelompok yang sesuai agar skenario laboratorium realistis.

## Bagian F — Demonstrasi cp

**Command:**

```bash
mkdir Backup
cp Kelas-X/Kelompok-1/tugas-jaringan.txt Backup/
ls -l Kelas-X/Kelompok-1/
ls -l Backup/
```

**Penjelasan:** `cp source destination` menyalin file. File sumber tetap ada; hanya duplikat yang dibuat di tujuan. Direktori Backup digunakan sebagai simulasi cadangan.

## Bagian G — Demonstrasi mv

**Command:**

```bash
mv Backup/tugas-jaringan.txt Kelas-X/Kelompok-2/
ls -l Backup/
ls -l Kelas-X/Kelompok-2/
```

**Penjelasan:** `mv` memindahkan file dari lokasi awal ke tujuan. Setelah operasi, file tidak lagi ada di lokasi awal. `mv` juga dapat digunakan untuk rename.

## Bagian H — Demonstrasi rm

**Command:**

```bash
touch Backup/file-sementara.txt
ls -l Backup/
rm Backup/file-sementara.txt
ls -la Backup/
```

**Penjelasan:** `rm` menghapus file. Tidak ada recycle bin secara default, sehingga harus memastikan path benar sebelum menghapus. Direktori Backup kosong setelah penghapusan.

## Bagian I — Verifikasi Akhir

**Command:**

```bash
cd ~/SharedLab
tree
find . -type f
```

**Penjelasan:**
- `find . -type f`: mencari semua file reguler mulai dari direktori saat ini (`.`).
- Perbedaan dengan `tree`: `tree` menampilkan hierarki visual; `find` menghasilkan daftar path yang cocok untuk scripting.

**Hasil Praktik (aktual):** 6 file reguler ditemukan (BACA-SAYA.txt + 5 file tugas/dokumentasi, salah satunya hasil cp/mv).

## Kesimpulan

Struktur SharedLab terorganisir per kelas dan kelompok; operasi file dasar (cp, mv, rm) berhasil didemonstrasikan.

## Bukti Pendukung (Evidence)

### 04 — Kondisi LabAwal

![Pembuatan dan tree LabAwal](../evidence/part-1-directory-navigation/04-labawal-creation-and-tree.png)

**Caption:** Pembuatan direktori dan file simulasi untuk memeriksa kondisi awal.

**Command yang terlihat:** `mkdir`, `touch`, `tree ~/LabAwal`

**Analisis Output:** Tree menampilkan struktur LabAwal dengan lima folder dan lima file, termasuk folder bernama `baru` dan `baru (3)`.

**Hubungan dengan Tujuan Praktik:** Menunjukkan kondisi awal yang menjadi alasan pengorganisasian direktori.

### 05 — Pemeriksaan Awal SharedLab

![Lokasi dan isi awal SharedLab](../evidence/part-1-directory-navigation/05-sharedlab-directory-check.png)

**Caption:** Verifikasi lokasi SharedLab sebelum pembuatan struktur kelas.

**Command yang terlihat:** `mkdir SharedLab`, `cd SharedLab`, `pwd`, `ls -la`

**Analisis Output:** Path yang terlihat adalah `/home/lenovo/SharedLab`; isi direktori hanya menampilkan `.` dan `..`.

**Hubungan dengan Tujuan Praktik:** Memastikan operasi selanjutnya dilakukan di direktori yang dituju.

### 06 — Membuat dan Membaca BACA-SAYA.txt

![Pembuatan dan pembacaan BACA-SAYA.txt](../evidence/part-2-file-management/06-baca-saya-creation-and-cat.png)

**Caption:** Menulis panduan penggunaan SharedLab dan membaca kembali isinya.

**Command yang terlihat:** `cat > BACA-SAYA.txt`, `cat BACA-SAYA.txt`, `touch`

**Analisis Output:** Teks aturan SharedLab terlihat pada terminal, kemudian beberapa command `touch` untuk file tugas.

**Hubungan dengan Tujuan Praktik:** Menyediakan petunjuk penggunaan dan menunjukkan operasi file teks dasar.

### 07 — Struktur Kelas dan Kelompok

![Struktur kelas dan kelompok hasil tree](../evidence/part-2-file-management/07-class-group-tree-structure.png)

**Caption:** Pemeriksaan struktur SharedLab setelah direktori dan file contoh dibuat.

**Command yang terlihat:** `echo`, `tree`

**Analisis Output:** Tree menampilkan `Kelas-X`, `Kelas-XI`, `Kelas-XII` dan kelompok di dalamnya; file contoh terlihat pada kelompok di `Kelas-X`.

**Hubungan dengan Tujuan Praktik:** Memeriksa hierarki kelas dan kelompok serta penempatan file contoh.

### 08 — Operasi cp, mv, dan rm

![Rangkaian cp, mv, dan rm beserta listing](../evidence/part-2-file-management/08-cp-mv-rm-operations.png)

**Caption:** Demonstrasi penyalinan, pemindahan, dan penghapusan file.

**Command yang terlihat:** `cp`, `mv`, `rm`, `ls -l`, `ls -la`

**Analisis Output:** Percobaan awal memakai `Backup` menghasilkan error karena nama/path tidak cocok. Perintah berikutnya memakai `backup`; listing memperlihatkan hasil salinan, file pada tujuan setelah `mv`, dan `backup` kosong setelah `rm`.

**Hubungan dengan Tujuan Praktik:** Memperlihatkan perbedaan salin, pindah, dan hapus sekaligus pentingnya mencocokkan path dan kapitalisasi.

### 09 — Verifikasi Struktur dan File dengan tree/find

![Tree dan daftar file hasil find](../evidence/part-2-file-management/09-final-structure-and-find.png)

**Caption:** Pemeriksaan struktur dan pencarian file setelah operasi manajemen.

**Command yang terlihat:** `tree`, `find . -type f`

**Analisis Output:** Tree menampilkan struktur SharedLab termasuk `backup`; `find` menampilkan path file yang terlihat pada tangkapan layar.

**Hubungan dengan Tujuan Praktik:** Memeriksa keadaan akhir menggunakan representasi hierarki dan daftar file.

### 14 — Struktur Akhir SharedLab

![Tree akhir dan listing tingkat atas](../evidence/part-2-file-management/14-final-sharedlab-tree-and-list.png)

**Caption:** Pemeriksaan tree dan listing tingkat atas setelah konfigurasi.

**Command yang terlihat:** `tree`, `ls -l`

**Analisis Output:** Struktur kelas dan file terlihat; listing tingkat atas menampilkan `BACA-SAYA.txt`, direktori kelas, serta `backup`.

**Hubungan dengan Tujuan Praktik:** Memberikan ringkasan visual hasil pengorganisasian SharedLab.
EOF