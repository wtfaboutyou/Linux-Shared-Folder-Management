# 06 - Permission Management

## Tujuan
Mengatur ownership dan permission folder/file.

## Command
```bash
cd ~/SharedLab
sudo chmod -R 777 Kelas-X Kelas-XI Kelas-XII
sudo chown "$USER":"$USER" . BACA-SAYA.txt Kelas-X Kelas-XI Kelas-XII
sudo chown -R kelompok1:kelompok1 Kelas-X/Kelompok-1 Kelas-XI/Kelompok-1 Kelas-XII/Kelompok-1
sudo chown -R kelompok2:kelompok2 Kelas-X/Kelompok-2 Kelas-XI/Kelompok-2 Kelas-XII/Kelompok-2
sudo chown -R kelompok3:kelompok3 Kelas-X/Kelompok-3 Kelas-XI/Kelompok-3 Kelas-XII/Kelompok-3
sudo find Kelas-X Kelas-XI Kelas-XII -type d -exec chmod 755 {} +
sudo find Kelas-X Kelas-XI Kelas-XII -type f -exec chmod 644 {} +
sudo chmod 644 BACA-SAYA.txt
sudo chmod 755 .
```

## Verifikasi Aktual
```
drwxr-xr-x 755 lenovo:lenovo .
drwxr-xr-x 755 lenovo:lenovo Kelas-X
drwxr-xr-x 755 kelompok1:kelompok1 Kelas-X/Kelompok-1
-rw-r--r-- 644 kelompok1:kelompok1 Kelas-X/Kelompok-1/tugas-jaringan.txt
```

## Analisis
- 777 tidak aman: semua user bisa baca/tulis/eksekusi.
- 755: owner rwx, group/others rx.
- 644: owner rw, group/others r.
- chown -R mengubah ownership rekursif.

## Kesimpulan
Permission akhir sesuai konfigurasi yang diharapkan.
EOF