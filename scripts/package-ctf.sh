#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST="$ROOT/dist"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$DIST" "$STAGE/NULL-TRACE"
cp "$ROOT/index.html" "$STAGE/NULL-TRACE/index.html"
cp "$ROOT/PLAYER-GUIDE.txt" "$STAGE/NULL-TRACE/PLAYER-GUIDE.txt"
echo "NULL//TRACE encrypted challenge pack"
echo "1) age (disarankan)"
echo "2) 7-Zip AES-256"
read -r -p "Pilihan [1/2]: " METHOD
case "$METHOD" in
  1)
    command -v age >/dev/null 2>&1 || { echo "age belum terpasang."; exit 1; }
    OUT="$DIST/NULL-TRACE-CTF.tar.gz.age"
    tar -czf "$STAGE/NULL-TRACE.tar.gz" -C "$STAGE" NULL-TRACE
    age -p -o "$OUT" "$STAGE/NULL-TRACE.tar.gz"
    ;;
  2)
    command -v 7z >/dev/null 2>&1 || { echo "7z belum terpasang."; exit 1; }
    OUT="$DIST/NULL-TRACE-CTF.7z"
    echo "7-Zip akan meminta password. Gunakan password kuat dan unik."
    7z a -t7z -mhe=on -mem=AES256 "$OUT" "$STAGE/NULL-TRACE"
    ;;
  *) echo "Pilihan tidak valid."; exit 1 ;;
esac
echo "Selesai: $OUT"
echo "Jangan commit arsip atau password ke repository publik."
echo "Bagikan password melalui kanal terpisah."
