# NULL//TRACE — Global Hacker Puzzle CTF

CTF lokal dengan empat tahap:
1. **JPEG Digital Forensics** — analisis marker APP15, metadata hex terbalik, payload setelah EOI, ekstraksi token.
2. **Cipher Breaking** — pecahkan pesan Atbash.
3. **Hash Security Vault** — SHA-256 Proof of Work dengan target lima angka nol di depan.
4. **Final Flag** — terbuka setelah validasi seluruh tahap.

## Enkripsi paket tantangan

Paket distribusi dapat dienkripsi sebelum diberikan kepada peserta. Metode utama adalah **age**; alternatifnya **7-Zip AES-256** dengan enkripsi header.

### Membuat arsip terenkripsi

Prasyarat: `tar` dan `age` (disarankan) atau `7z`.

```bash
bash scripts/package-ctf.sh
```

Script mengemas `index.html` dan `PLAYER-GUIDE.txt`, meminta metode enkripsi, lalu meminta password secara interaktif. Arsip dibuat di folder `dist/`.

Untuk age, dekripsi dengan:

```bash
age -d -o NULL-TRACE-CTF.tar.gz dist/NULL-TRACE-CTF.tar.gz.age
tar -xzf NULL-TRACE-CTF.tar.gz
```

Untuk 7-Zip, buka `dist/NULL-TRACE-CTF.7z` dan masukkan password.

**Bagikan password melalui kanal terpisah. Jangan commit password, private key, atau arsip distribusi ke repository publik.**

## Catatan penting tentang GitHub

Enkripsi arsip hanya melindungi salinan paket yang dienkripsi. File `index.html` yang sudah ada di repository publik tetap dapat dibaca dan jawaban client-side dapat diperiksa dari source code maupun riwayat Git.

Untuk kompetisi yang benar-benar rahasia:
1. Ubah repository sumber menjadi **Private** sebelum membagikan tantangan.
2. Bagikan hanya arsip terenkripsi kepada peserta.
3. Jangan mengunggah file plaintext atau password ke repository publik.
4. Menghapus file dari commit terbaru tidak menghapus salinannya dari riwayat Git.

## Pilihan alat
- **age**: pilihan utama untuk mengenkripsi satu paket distribusi.
- **7-Zip AES-256**: alternatif praktis untuk pengguna Windows.
- **Cryptomator/VeraCrypt**: cocok untuk menyimpan folder master tantangan dalam vault terenkripsi.
- **Kopia/Restic**: cocok untuk backup terenkripsi, bukan format utama distribusi CTF.

## Menjalankan game

Setelah arsip didekripsi, buka `index.html` di browser modern. Jika Web Crypto dibatasi pada file lokal:

```bash
python -m http.server 8000
```

Lalu buka `http://localhost:8000`.

## Batasan keamanan

Ini adalah CTF latihan lokal. Validasi dan flag berada di JavaScript sisi klien sehingga dapat diperiksa melalui DevTools. Enkripsi arsip melindungi file saat dibagikan, tetapi tidak menjadikan validasi client-side sebagai sistem kompetisi rahasia. Untuk kompetisi sungguhan, pindahkan validasi ke backend dan gunakan flag unik per tim.
