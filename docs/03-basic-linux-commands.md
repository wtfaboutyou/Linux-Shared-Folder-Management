# 03 - Basic Linux Commands

## Tujuan

Memahami perbedaan `ls`, `ls -l`, dan `ls -la` untuk audit isi direktori.

## ls

**Tujuan:** Menampilkan nama file dan direktori pada lokasi saat ini.

**Command:**

```bash
ls
```

**Penjelasan:** `ls` tanpa opsi menampilkan daftar nama entry secara ringkas. Tidak menampilkan permission, owner, atau file tersembunyi.

**Analisis:** Cocok untuk melihat isi direktori secara cepat, tetapi tidak cukup untuk audit permission.

## ls -l

**Tujuan:** Menampilkan informasi detail setiap file dan direktori.

**Command:**

```bash
ls -l
```

**Penjelasan:** Opsi `-l` menghasilkan format panjang. Setiap baris terdiri dari:
- Tipe file dan permission (misalnya `-rw-r--r--` atau `drwxr-xr-x`).
- Jumlah hard link.
- Owner.
- Group.
- Ukuran file dalam byte.
- Tanggal dan waktu modifikasi terakhir.
- Nama file atau direktori.

**Analisis:** Output ini penting untuk memeriksa kepemilikan dan permission sebelum dan sesudah konfigurasi.

## ls -la

**Tujuan:** Menampilkan semua entry termasuk file tersembunyi.

**Command:**

```bash
ls -la
```

**Penjelasan:** Opsi `-a` menyertakan entry yang diawali titik (`.`), seperti `.` dan `..` serta file konfigurasi tersembunyi. Kombinasi `-la` memberikan informasi lengkap.

**Analisis:** Digunakan untuk memeriksa direktori SharedLab yang masih kosong dan memastikan tidak ada file tersembunyi yang tidak diinginkan.

## Kesimpulan

`ls` untuk tampilan cepat, `ls -l` untuk audit permission, `ls -la` untuk audit lengkap termasuk file tersembunyi.

## Install tree

**Tujuan:** Memvisualisasikan struktur direktori secara hierarkis.

**Command:**

```bash
sudo apt install tree -y
tree
```

**Penjelasan:** `tree` menampilkan direktori dan file dalam bentuk pohon. Visualisasi ini membantu mengidentifikasi struktur yang berantakan dan memverifikasi hasil pembuatan direktori.

**Analisis:** Pada `~/LabAwal`, `tree` menunjukkan direktori dengan nama tidak konsisten dan file tersebar. Pada `SharedLab`, `tree` menunjukkan struktur yang rapi per kelas dan kelompok.

## Bukti Pendukung (Evidence)

### 01 — Memperbarui Indeks Paket

![Output sudo apt update](../evidence/part-1-basic-commands/01-apt-update-results.png)

**Caption:** Pengambilan metadata paket dari repositori Ubuntu.

**Command yang terlihat:** `sudo apt update`

**Analisis Output:** Output menampilkan repositori yang diperbarui dan jumlah paket yang dapat di-upgrade. Screenshot ini menunjukkan hasil command yang terlihat, bukan validasi kondisi paket setelahnya.

**Hubungan dengan Tujuan Praktik:** Menunjukkan persiapan environment untuk memasang dan menggunakan utilitas Linux.

### 02 — Output Upgrade Paket (Perlu Pengganti)

![Output upgrade yang terpotong](../evidence/review-needed/02-apt-upgrade-output-incomplete.png)

**Caption:** Command upgrade dan sebagian daftar paket yang akan diperbarui.

**Command yang terlihat:** `sudo apt upgrade -y`

**Analisis Output:** Daftar paket terlihat, tetapi gambar berakhir sebelum output akhir proses. Screenshot ini belum membuktikan bahwa upgrade selesai.

**Hubungan dengan Tujuan Praktik:** Mendokumentasikan command administrasi paket; bukti penyelesaian masih memerlukan screenshot pengganti.

### 03 — whoami, pwd, hostname, ls, dan Install tree

![Perintah identitas, navigasi, listing, dan instalasi tree](../evidence/part-1-directory-navigation/03-environment-and-basic-commands.png)

**Caption:** Pemeriksaan environment sekaligus contoh command dasar.

**Command yang terlihat:** `whoami`, `pwd`, `hostname`, `ls`, `ls -l`, `ls -la`, `sudo apt install tree -y`

**Analisis Output:** Terlihat akun `lenovo`, direktori `/home/lenovo`, hostname `LAPTOP-3QDQ3LUP`, listing home, serta keterangan bahwa `tree` sudah versi terbaru.

**Hubungan dengan Tujuan Praktik:** Menghubungkan pemeriksaan environment dan isi direktori dengan penggunaan utilitas dasar.

### 04 — Pemakaian tree pada LabAwal

![Struktur LabAwal dengan tree](../evidence/part-1-directory-navigation/04-labawal-creation-and-tree.png)

**Caption:** Pemeriksaan hierarki LabAwal dengan `tree`.

**Command yang terlihat:** `tree ~/LabAwal`

**Analisis Output:** Struktur lima direktori dan lima file terlihat, termasuk folder dengan nama yang tidak konsisten.

**Hubungan dengan Tujuan Praktik:** Memahami fungsi `tree` untuk membaca hierarki direktori.

### 05 — Membaca BACA-SAYA.txt

![Pembuatan dan pembacaan BACA-SAYA.txt](../evidence/part-2-file-management/06-baca-saya-creation-and-cat.png)

**Caption:** Pembuatan file panduan dan pembacaan isinya.

**Command yang terlihat:** `cat > BACA-SAYA.txt`, `cat BACA-SAYA.txt`

**Analisis Output:** Isi panduan SharedLab tampak di terminal, diikuti command `touch` untuk beberapa file kelompok.

**Hubungan dengan Tujuan Praktik:** Menunjukkan penggunaan `cat` untuk menulis dan membaca dokumentasi teks.

### 06 — Pencarian File dengan find

![Struktur akhir dan daftar file hasil find](../evidence/part-2-file-management/09-final-structure-and-find.png)

**Caption:** Pencarian file reguler dari direktori SharedLab.

**Command yang terlihat:** `find . -type f`

**Analisis Output:** Output mencantumkan path file di bawah `Kelas-X` dan `BACA-SAYA.txt`; screenshot juga memperlihatkan struktur `tree` sebelum pencarian.

**Hubungan dengan Tujuan Praktik:** Menunjukkan pencarian file secara rekursif sebagai cara memeriksa isi direktori.
EOF