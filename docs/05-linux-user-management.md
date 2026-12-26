# 05 - Linux User Management

## Tujuan

Membuat akun Linux untuk masing-masing kelompok dan memverifikasi identitas.

## Step 1 — Membuat Akun

**Tujuan:** Setiap kelompok memerlukan akun sendiri agar kepemilikan dan permission dapat diterapkan per kelompok.

**Command:**

```bash
cd ~/SharedLab
sudo adduser kelompok1
sudo adduser kelompok2
sudo adduser kelompok3
```

**Penjelasan:**
- `adduser`: membuat akun pengguna baru secara interaktif, termasuk home directory dan password.
- `sudo`: menjalankan perintah dengan hak akses root karena pembuatan user memerlukan privilege.
- Jika akun sudah tersedia, jangan membuat ulang; periksa terlebih dahulu dengan `id`.

**Catatan:** Password dimasukkan langsung oleh pengguna di terminal dan tidak dicatat dalam dokumentasi.

## Step 2 — Verifikasi Akun

**Command:**

```bash
id kelompok1
id kelompok2
id kelompok3
```

**Hasil Praktik (aktual):**

```
uid=1011(kelompok1) gid=1011(kelompok1) groups=1011(kelompok1),100(users)
uid=1012(kelompok2) gid=1012(kelompok2) groups=1012(kelompok2),100(users)
uid=1013(kelompok3) gid=1013(kelompok3) groups=1013(kelompok3),100(users)
```

**Analisis:**
- UID (User ID): identitas numerik unik pengguna.
- GID (Group ID): grup utama pengguna.
- groups: daftar grup yang diikuti, termasuk grup `users` (GID 100).

**Alasan Penggunaan:** Verifikasi memastikan akun benar-benar tersedia dan siap digunakan untuk pengaturan ownership.

**Kesimpulan:** Tiga akun kelompok tersedia dengan UID/GID berbeda dan siap digunakan.
EOF