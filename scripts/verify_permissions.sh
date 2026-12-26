#!/usr/bin/env bash
set -euo pipefail
BASE="${HOME}/SharedLab"
cd "$BASE"
echo "=== Directories ==="
ls -ld . Kelas-X Kelas-XI Kelas-XII
ls -ld Kelas-X/Kelompok-* Kelas-XI/Kelompok-* Kelas-XII/Kelompok-*
echo "=== Files ==="
stat -c '%A %a %U:%G %n' Kelas-X/Kelompok-*/*
echo "=== Tree ==="
tree
EOF