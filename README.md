# Laporan-Magang-CV-Nore-Inovasi

Laporan magang ditulis dengan [Typst](https://typst.app). Semua isi laporan ada di folder `data/` (JSON); file `.typ` hanya mengatur tampilan. Untuk mengisi laporan, cukup edit JSON.

## Struktur

```
Laporan Magang_Daniel Adi Pratama_TI-4A.typ   setup halaman + urutan isi
komponen.typ                                  komponen/helper (jarang perlu diubah)
data/
  metadata.json           identitas, kampus, dosen, pimpinan, tanggal
  kata_pengantar.json     paragraf dan daftar ucapan terima kasih
  bab.json                isi Bab 1-4
  lampiran.json           daftar lampiran (nama file + caption)
gambar/                   semua gambar, dikelompokkan: logo/, perusahaan/, diagram/, screenshot/, lampiran/
```

## Kompilasi

```sh
typst compile "Laporan Magang_Daniel Adi Pratama_TI-4A.typ"
# atau pantau perubahan:
typst watch "Laporan Magang_Daniel Adi Pratama_TI-4A.typ"
```

## Aturan teks (berlaku di semua JSON)

- Teks ditulis dalam markup Typst: `_miring_`, `*tebal*`, `` `kode` ``. Tanda `#` dan `$` punya arti khusus di Typst; awali dengan `\` (di JSON: `\\#`) jika ingin menampilkannya.
- Di JSON, `"` ditulis `\"` dan baris baru ditulis `\n`. Tidak boleh ada koma di elemen terakhir.
- **Variabel**: `{kunci}` otomatis diganti dari `data/metadata.json`. Contoh: `{kampus}`, `{tempat_magang}`, `{koor_prodi.nama}`, `{pimpinan_perusahaan.jabatan}`. Pakai ini daripada mengetik ulang nama yang sama.

## `data/metadata.json`

Identitas yang tampil di sampul, halaman pengesahan, dan kata pengantar: `judul`, `topik`, `nama`, `nim`, `prodi`, `jurusan`, `kampus`, `tahun`, `tempat_magang`, `posisi`, `mulai_magang`, `selesai_magang`, `kota`, `tanggal_pengesahan`, serta `koor_prodi`, `dosen_pembimbing`, `pimpinan_perusahaan`, `pembimbing_industri` (masing-masing `nama`, kadang `nip`/`jabatan`). `nip` ditulis sebagai string.

`judul` dipakai di sampul (diawali tulisan "LAPORAN MAGANG" yang sudah tetap di `.typ`, jadi jangan diulang di sini), `topik` di halaman pengesahan.

## `data/bab.json`

Array bab. Urutan array = urutan bab (BAB I, II, ...).

```json
{
  "judul": "Pelaksanaan Magang",
  "bagian": [
    { "judul": "Deskripsi Pelaksanaan Magang", "isi": ["Paragraf pengantar.", { "tabel": { "...": "lihat bagian tabel" } }] },
    {
      "judul": "Dasar Teori",
      "isi": ["Paragraf pengantar subbab 3.2."],
      "subbab": [
        { "judul": "PHP", "isi": ["Paragraf pertama.", "Paragraf kedua dengan _miring_."] },
        { "judul": "Laravel" }
      ]
    }
  ]
}
```

| Level | Field | Keterangan |
|---|---|---|
| Bab | `judul`, `bagian` | `judul` otomatis huruf kapital. `bagian` = subbab level 2 (1.1, 1.2, ...) |
| Bagian (2) | `judul` | wajib; ditulis dengan huruf besar-kecil final (`"Visi dan Misi"`) |
| | `isi` | array elemen: string = paragraf, objek = daftar/poin/gambar/tabel/kode/lampiran (lihat di bawah). Tanpa `isi`, `daftar`, dan `subbab` -> placeholder `lorem ipsum` |
| | `daftar` | array item daftar bernomor, tampil setelah isi |
| | `subbab` | array subbab level 3 (1.1.1, ...) dengan field `judul`, `isi`, `daftar` yang sama; subbab level 3 boleh punya `subbab` lagi (level 4, 1.1.1.1) |

Cara umum:

- **Menambah subbab**: tambahkan objek `{ "judul": "..." }` di `subbab`/`bagian`. Penomoran otomatis.
- **Menghapus/mengurutkan**: hapus atau pindahkan objeknya.
- **Mengisi teks**: ganti placeholder dengan `"isi": ["paragraf 1", "paragraf 2"]`. Satu string = satu paragraf.
- **Menambah bab**: tambahkan objek `{ "judul": ..., "bagian": [...] }` di array paling luar.
- Tiap judul dan isinya otomatis tidak terpotong antar halaman.

## `data/kata_pengantar.json`

- `paragraf`: array paragraf pembuka.
- `ucapan`: daftar bernomor ucapan terima kasih. Nama dosen/pimpinan sebaiknya memakai variabel (`{dosen_pembimbing.nama}`) agar sinkron dengan data lain.

## Daftar, poin, dan paragraf tanpa indentasi

Elemen ini ditulis sebagai objek di dalam array `isi`, jadi bisa disisipkan di antara paragraf:

```json
{ "daftar": ["Item bernomor 1", "Item bernomor 2"] }
{ "poin": ["Item berpoin 1", "Item berpoin 2"] }
{ "tanpa_indent": "Paragraf tanpa indentasi baris pertama" }
```

## Snippet gambar, tabel, dan lampiran

Tiga jenis elemen ini ditulis sebagai objek di dalam array `isi` (di antara paragraf) pada `bab.json`. Gambar dan lampiran cukup merujuk **path file** relatif terhadap folder `gambar/` (mis. `logo/Logo_PHP.png`); lampiran boleh berupa array file untuk beberapa foto dalam satu halaman.

**Gambar** (masuk Daftar Gambar):

```json
{ "gambar": "arsitektur.png", "caption": "Arsitektur sistem", "lebar": 80 }
```

`lebar` = persen lebar halaman, opsional (default 80). `label` = nama untuk dirujuk di teks dengan `@nama` (mis. `"label": "gbr-logo"` lalu `@gbr-logo` jadi "Gambar 2.1"), opsional.

**Pohon direktori** (masuk Daftar Gambar, memakai paket `treet`):

```json
{
  "pohon": {
    "attachment/": {
      "banners/": { "2026/12/22/": { "banner_1.jpg": null } },
      "carton_image/": null
    }
  },
  "caption": "Struktur direktori attachment"
}
```

Kunci = nama file/folder, nilai = isi folder (objek bersarang); file atau folder kosong diberi `null`. `label` opsional seperti gambar.

**Potongan kode** (masuk Daftar Gambar):

```json
{ "kode": "delivery-order.json", "caption": "Respons API detail delivery order" }
```

File ditaruh di folder `kode/` (isi apa adanya, tanpa escape). Bahasa untuk syntax highlight diambil dari ekstensi file; ganti dengan `"bahasa": "python"` jika perlu. `label` opsional seperti gambar.

**Tabel** (masuk Daftar Tabel):

```json
{
  "tabel": {
    "caption": "Daftar Endpoint",
    "kolom": ["Endpoint", "Fungsi"],
    "lebar": [1, 2],
    "baris": [
      ["GET /lists", "Menampilkan daftar"],
      [["Poin satu", "Poin dua"], { "isi": "Sel gabungan 2 baris", "rowspan": 2 }],
      [["Poin tiga"]]
    ]
  }
}
```

- `lebar`: perbandingan lebar kolom, opsional (default sama rata).
- `rata`: `"kiri"` membuat isi sel rata kiri (default kolom selain pertama rata tengah). `label` opsional untuk dirujuk dengan `@nama`.
- Sel = string, **array string** (jadi poin-poin), atau objek `{ "isi": ..., "rowspan": n, "colspan": n }` untuk sel gabungan.
- Sel yang hanya berisi `-` ditulis `"\\-"`, karena `-` di awal teks dibaca Typst sebagai poin daftar.
- Tabel boleh pecah antar halaman. Teks setelah tabel tetap mengalir normal.

**Lampiran** (masuk Daftar Lampiran):

```json
{ "lampiran": "surat-keterangan.png", "caption": "Surat keterangan magang" }
```

Lampiran ditaruh di `data/lampiran.json` (array berisi objek di atas); otomatis tampil di bagian LAMPIRAN di akhir laporan. Objek yang sama juga bisa ditaruh di `isi` bab mana pun.

`caption` memakai aturan teks yang sama (markup dan variabel).

Penomoran gambar, tabel, dan lampiran otomatis per bab (`Gambar 2.3` = gambar ke-3 di Bab II). Lampiran yang ada di `data/lampiran.json` (bagian LAMPIRAN) bernomor urut biasa: `Lampiran 1`, `Lampiran 2`, ...

## Sitasi dan Daftar Pustaka

Referensi disimpan di `Laporan_Magang.bib` (ekspor dari Zotero). Di teks JSON mana pun, kutip dengan `@kunci` (mis. `@thestandishgroupCHAOSReport20152015a`) atau `@kunci[hlm. 5]` untuk menyebut halaman. Daftar Pustaka dibuat otomatis (gaya APA) hanya dari entri yang dikutip.
