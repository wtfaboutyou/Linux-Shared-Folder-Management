#!/usr/bin/env bash
set -euo pipefail
for u in kelompok1 kelompok2 kelompok3; do
  if id "$u" >/dev/null 2>&1; then
    echo "User $u sudah ada, dilewati."
  else
    sudo adduser "$u"
  fi
  id "$u"
done
EOF