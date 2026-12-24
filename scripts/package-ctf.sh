#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST="$ROOT/dist"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

# Check both tools before creating either archive.
command -v age >/dev/null 2>&1 || {
  echo "age belum terpasang. Pasang age lalu jalankan ulang."
  exit 1
}
command -v 7z >/dev/null 2>&1 || {
  echo "7z belum terpasang. Pasang 7-Zip/p7zip lalu jalankan ulang."
  exit 1
}

mkdir -p "$DIST" "$STAGE/NULL-TRACE"
cp "$ROOT/index.html" "$STAGE/NULL-TRACE/index.html"
cp "$ROOT/PLAYER-GUIDE.txt" "$STAGE/NULL-TRACE/PLAYER-GUIDE.txt"

echo "NULL//TRACE — membuat DUA arsip terenkripsi"
echo "Arsip age dan 7-Zip akan dibuat secara berurutan."
echo "Gunakan password kuat. Kamu akan diminta memasukkan password untuk masing-masing arsip."
echo

# Create age archive.
tar -czf "$STAGE/NULL-TRACE-CTF.tar.gz" -C "$STAGE" NULL-TRACE
AGE_OUT="$DIST/NULL-TRACE-CTF.tar.gz.age"
echo "[1/2] Membuat arsip age..."
age -p -o "$AGE_OUT" "$STAGE/NULL-TRACE-CTF.tar.gz"

# Create 7-Zip archive.
SEVEN_OUT="$DIST/NULL-TRACE-CTF.7z"
echo
echo "[2/2] Membuat arsip 7-Zip AES-256..."
echo "7-Zip akan meminta password secara interaktif."
7z a -t7z -mhe=on -mem=AES256 "$SEVEN_OUT" "$STAGE/NULL-TRACE"

echo
echo "Selesai. Dua arsip berhasil dibuat:"
echo " - $AGE_OUT"
echo " - $SEVEN_OUT"
echo "Simpan kedua password dengan aman. Password mungkin berbeda."
echo "Jangan commit arsip atau password ke repository publik."
echo "Bagikan password melalui kanal terpisah dari file arsip."
