# AGENTS.md

Laporan magang ditulis dengan Typst. Panduan lengkap mengisi laporan ada di `README.md`.

## Struktur

- `Laporan Magang_Daniel Adi Pratama_TI-4A.typ`: setup halaman dan urutan isi.
- `komponen.typ`: komponen/helper.
- `data/*.json`: seluruh isi laporan (metadata, kata pengantar, bab, lampiran).
- `gambar/`: semua gambar dan file lampiran.

## Aturan

- Isi laporan yang bisa berubah ditaruh di `data/*.json`, bukan ditulis langsung di `.typ`.
- Bagian yang dipakai lebih dari sekali dijadikan komponen di `komponen.typ`.
- **Setiap kali menambah atau mengubah file JSON, format/rapikan file tersebut sebelum selesai.**
  - Di Zed: `ctrl+shift+i`.
  - Dari terminal: `npx --yes prettier --write "data/**/*.json"` (formatter yang sama dengan Zed).
- Setelah mengubah `.typ` atau JSON, pastikan kompilasi lolos: `typst compile "Laporan Magang_Daniel Adi Pratama_TI-4A.typ"`.
