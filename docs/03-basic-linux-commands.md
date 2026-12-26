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
EOF