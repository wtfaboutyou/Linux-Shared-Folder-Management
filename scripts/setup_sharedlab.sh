#!/usr/bin/env bash
set -euo pipefail
BASE="${HOME}/SharedLab"
if [ ! -d "$BASE" ]; then
  echo "Direktori $BASE tidak ditemukan. Buat terlebih dahulu." >&2
  exit 1
fi
cd "$BASE"
mkdir -p Kelas-X/Kelompok-{1,2,3}
mkdir -p Kelas-XI/Kelompok-{1,2,3}
mkdir -p Kelas-XII/Kelompok-{1,2,3}
echo "SharedLab structure ready at $BASE"
EOF