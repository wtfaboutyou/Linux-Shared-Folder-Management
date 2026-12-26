#!/usr/bin/env bash
set -euo pipefail
BASE="${HOME}/SharedLab"
cd "$BASE"
sudo chown "$USER":"$USER" . BACA-SAYA.txt Kelas-X Kelas-XI Kelas-XII
sudo chown -R kelompok1:kelompok1 Kelas-X/Kelompok-1 Kelas-XI/Kelompok-1 Kelas-XII/Kelompok-1
sudo chown -R kelompok2:kelompok2 Kelas-X/Kelompok-2 Kelas-XI/Kelompok-2 Kelas-XII/Kelompok-2
sudo chown -R kelompok3:kelompok3 Kelas-X/Kelompok-3 Kelas-XI/Kelompok-3 Kelas-XII/Kelompok-3
sudo find Kelas-X Kelas-XI Kelas-XII -type d -exec chmod 755 {} +
sudo find Kelas-X Kelas-XI Kelas-XII -type f -exec chmod 644 {} +
sudo chmod 644 BACA-SAYA.txt
sudo chmod 755 .
echo "Permissions applied."
EOF