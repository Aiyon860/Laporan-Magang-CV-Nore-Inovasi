// Halaman pengesahan industri berdiri sendiri (untuk dicetak/ditandatangani pihak industri).
#import "komponen.typ": *

#set page(
  paper: "a4",
  margin: (left: 4cm, top: 3cm, right: 3cm, bottom: 3cm),
)
#set text(font: "Times New Roman", size: 12pt, lang: "id")
#set par(justify: false, spacing: 1.5em, leading: 1.1em)
#set document(title: "Halaman Pengesahan Industri", author: laporan.nama)
#show heading.where(level: 1): set align(center)
#show heading: set text(size: 14pt)

#halaman_pengesahan(
  "halaman pengesahan industri",
  (
    label: [Mengetahui, \ #laporan.pimpinan_perusahaan.jabatan #laporan.tempat_magang],
    orang: laporan.pimpinan_perusahaan,
  ),
  (label: [Menyetujui, \ Pembimbing Industri], orang: laporan.pembimbing_industri),
  tanggal: laporan.tanggal_pengesahan_industri,
  kolom: (auto, auto),
)
