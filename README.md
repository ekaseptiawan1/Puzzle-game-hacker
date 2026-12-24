# NULL//TRACE — Global Hacker Puzzle CTF

Game CTF berbasis website, berbahasa Indonesia, dengan tiga lapisan tantangan:
1. **Advanced JPEG forensics** — unduh JPEG dengan segmen APP15 khusus, metadata hex terbalik, dan payload setelah EOI. Pulihkan passphrase, lalu dekripsi token dengan AES-256-GCM (256-bit) dan PBKDF2-HMAC-SHA256 (450.000 iterasi). Ciphertext memakai authentication tag GCM; perubahan data akan menggagalkan autentikasi.
2. **Cipher lab** — pecahkan ciphertext menggunakan Atbash.
3. **Proof-of-work vault** — temukan nonce yang membuat SHA-256 dari pesan tantangan memiliki prefix `00000`.
4. **Final flag** — diberikan setelah seluruh tahapan selesai.

## Menjalankan
Tidak memerlukan backend, database, API key, atau dependensi eksternal.

- Buka `index.html` langsung di browser modern.
- Jika Web Crypto dibatasi pada file lokal, jalankan server lokal:
  ```bash
  python -m http.server 8000
  ```
  lalu buka http://localhost:8000

## Aturan dan keamanan
- Ini adalah **CTF latihan lokal**. Semua artefak dibuat di browser; tidak ada pemindaian jaringan, eksploitasi host, login, atau target pihak ketiga.
- Gunakan teknik forensik hanya pada file yang kamu miliki atau yang memang disediakan untuk latihan.
- Ini merupakan starter CTF client-side. Jawaban dan flag di JavaScript dapat diperiksa melalui DevTools; jangan gunakan sebagai platform kompetisi berhadiah atau untuk menyimpan rahasia sungguhan. Untuk CTF kompetitif, pindahkan validasi flag ke backend, buat flag per tim, batasi percobaan, dan jalankan layanan tantangan dalam container terisolasi.
- Kesulitan ditujukan untuk latihan pemula-menengah/menengah lanjut. Tantangan proof-of-work dapat ditingkatkan di server, tetapi jangan membuat browser peserta melakukan komputasi tanpa batas.

## Struktur
- `index.html` — seluruh UI, artefak JPEG, parser lokal, cipher, dan proof-of-work.
- `README.md` — panduan penggunaan dan batasan keamanan.

## Pengembangan berikutnya
- Backend terisolasi untuk flag server-side dan scoreboard.
- Challenge pack tambahan: EXIF/XMP, file carving, ZIP/polyglot, hash identification, dan crypto puzzle.
- Docker compose untuk deployment CTF lokal.
