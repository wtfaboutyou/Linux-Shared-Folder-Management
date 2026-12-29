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

## Bukti Pendukung (Evidence)

### 10 — Prompt Pembuatan Akun

![Prompt adduser untuk kelompok1 dan kelompok2](../evidence/part-3-user-management/10-adduser-prompts.png)

**Caption:** Tahap interaktif pembuatan akun `kelompok1` dan `kelompok2`.

**Command yang terlihat:** `sudo adduser kelompok1`, `sudo adduser kelompok2`

**Analisis Output:** Prompt password dan konfirmasi informasi pengguna terlihat. Screenshot ini sendiri tidak memperlihatkan output akhir pembuatan kedua akun.

**Hubungan dengan Tujuan Praktik:** Mendokumentasikan tahap interaktif; hasil keberadaan akun diperiksa pada screenshot berikutnya.

### 11 — Pembuatan kelompok3 dan Verifikasi UID/GID

![Adduser kelompok3 dan output id ketiga akun](../evidence/part-3-user-management/11-user-creation-and-id-verification.png)

**Caption:** Penyelesaian pembuatan akun `kelompok3` dan pemeriksaan identitas semua akun kelompok.

**Command yang terlihat:** `sudo adduser kelompok3`, `id kelompok1`, `id kelompok2`, `id kelompok3`

**Analisis Output:** Output `id` menampilkan UID/GID 1011, 1012, dan 1013 serta grup `users` untuk akun yang ditampilkan.

**Hubungan dengan Tujuan Praktik:** Memeriksa UID/GID yang menjadi dasar pengelolaan identitas dan ownership.

### 15 — Screenshot Keanggotaan Grup (Perlu Klarifikasi)

![Output groups untuk akun siswa](../evidence/review-needed/15-group-membership-clarification.png)

**Caption:** Output `groups` untuk akun `siswa1` sampai `siswa6`.

**Command yang terlihat:** `groups siswa1` hingga `groups siswa6`

**Analisis Output:** Terlihat grup `kelompok_a`, `kelompok_b`, dan `kelompok_c` di konteks `Linux-Group-Assignment-System`. Nama akun dan grup berbeda dari `kelompok1`–`kelompok3` pada praktik SharedLab.

**Hubungan dengan Tujuan Praktik:** Hubungan screenshot ini dengan praktik SharedLab belum dapat dipastikan; screenshot disimpan untuk klarifikasi dan belum dihitung sebagai bukti akun kelompok SharedLab.
EOF