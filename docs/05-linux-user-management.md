# 05 - Linux User Management

## Tujuan
Membuat akun kelompok dan memverifikasi identitas.

## Command
```bash
cd ~/SharedLab
sudo adduser kelompok1
sudo adduser kelompok2
sudo adduser kelompok3
id kelompok1
id kelompok2
id kelompok3
```

## Output Aktual
```
uid=1011(kelompok1) gid=1011(kelompok1) groups=1011(kelompok1),100(users)
uid=1012(kelompok2) gid=1012(kelompok2) groups=1012(kelompok2),100(users)
uid=1013(kelompok3) gid=1013(kelompok3) groups=1013(kelompok3),100(users)
```

## Analisis
- UID: identitas unik user.
- GID: grup utama.
- groups: grup tambahan (users).

## Kesimpulan
Tiga akun kelompok tersedia dengan UID/GID berbeda.
EOF