#import "komponen.typ": *

//---------- Setup/Preset
#set page(
  paper: "a4",
  margin: (left: 4cm, top: 3cm, right: 3cm, bottom: 3cm)
)

#set text(
  font: "Times New Roman",
  size: 12pt,
  lang: "id",
)

#set figure(
  numbering: nomor_figure,
  gap: 1.2em,
)
#show figure: set align(center)
#show figure: set block(width: 100%)
#show figure.where(kind: table): set block(breakable: true)

#set table(
  inset: 7pt,
  align: (x, y) => {
    if y == 0 { horizon }
    else if x == 0 { left }
    else { horizon + center }
  },
)
#show table.cell: set par(justify: false)

#show outline: it => {
  show heading: set align(center)
  show heading: set block(below: 3.6em)
  set heading(outlined: true)
  it
}

#show heading.where(level: 1): set align(center)

#show heading: set text(size: 12pt)

#let filename = "Laporan Magang_Daniel Adi Pratama_TI-4A"
#let cover_fs = 14pt

#set document(title: filename, author: laporan.nama)

#set par(
  justify: true,
  spacing: 1.5em,
  leading: 1.1em
)

//---------- Cover
#page()[
  #set align(center + horizon)
  #set text(size: cover_fs)
  #show title: set text(size: cover_fs)

  #stack(
    dir: ttb,
    spacing: 5em,

    title("LAPORAN MAGANG\n\n" + laporan.judul),
    image("gambar/logo/Logo_Polines.png", scaling: "smooth", height: 25%),

    block[
      Disusun oleh: \
      #laporan.nama \
      NIM #laporan.nim \
    ],
    block[
      #set text(weight: "bold")

      #upper("Program Studi " + laporan.prodi) \
      #upper("Jurusan " + laporan.jurusan) \
      #upper(laporan.kampus) \
      #laporan.tahun
    ]
  )
]

//---------- Halaman Pengesahan, Kata Pengantar, Daftar Isi, Daftar Gambar, Daftar Tabel, Daftar Lampiran
#set page(numbering: "i")
#show heading.where(level: 1): set text(size: 14pt)

//---------- Halaman Pengesahan Institusi (1/2)
#set par(justify: false)

#halaman_pengesahan(
  "halaman pengesahan institusi",
  (label: [Mengetahui, \ Koordinator Program Studi \ #laporan.prodi], orang: laporan.koor_prodi),
  (label: [Menyetujui, \ Dosen Pembimbing], orang: laporan.dosen_pembimbing),
)

#pagebreak()

//---------- Halaman Pengesahan Industri (2/2)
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

#pagebreak()

//---------- Kata Pengantar
#set enum(spacing: 1.8em)
#set par(justify: true)

#let kata_pengantar = json("data/kata_pengantar.json")

#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper[kata pengantar]),

  stack(
    spacing: 2em,

    ..kata_pengantar.paragraf.map(p => par(teks(p))),
    daftar_nomor(kata_pengantar.ucapan, indent: 1em),
  ),

  grid(
    columns: (1fr, 1fr, auto),
    row-gutter: 0.8em,
    rows: (auto, 10%, auto),

    [],[],[#laporan.kota, #laporan.tanggal_pengesahan \ Penulis],
    [],[],[],
    [],[],[#penandatangan(laporan.nama, keterangan: "NIM " + laporan.nim)],
  )
)

#pagebreak()

//------- Jarak antar list biasa
#set enum(spacing: 1em)

//---------- Daftar Isi, Gambar, Tabel, Lampiran
#daftar(
  "daftar isi",
  indent: level => 1.4em * level, // level mulai dari 0 (BAB = 0)
)
#pagebreak()

#daftar("daftar gambar", target: figure.where(kind: image))
#pagebreak()

#daftar("daftar tabel", target: figure.where(kind: table))
#pagebreak()

#daftar("daftar lampiran", target: figure.where(kind: "lampiran"))

//---------- Inti
#set par(
  first-line-indent: (amount: 0.5in, all: true),
)

#set page(numbering: "1")
#counter(page).update(1)

// BAB untuk level 1, "1.1" untuk level di bawahnya
#set heading(numbering: (..n) => if n.pos().len() == 1 {
  [BAB #numbering("I", ..n)]
} else {
  numbering("1.1", ..n)
})
// Judul bab: nomor gambar/tabel/lampiran diulang dari 1 di tiap bab
#show heading.where(level: 1): it => {
  for k in (image, table, "lampiran") { counter(figure.where(kind: k)).update(0) }
  context {
    if it.numbering == none {
      return align(center)[#upper(it.body)]
    }

    let n = counter(heading).at(it.location()).first()
    align(center)[#numbering(it.numbering, n) \ #upper(it.body)]
  }
}

//---------- Bab 1-4 (isi di data/bab.json)
#for b in json("data/bab.json") {
  bab(b)
  pagebreak()
}

//---------- Daftar Pustaka
#set heading(numbering: none)

#heading(upper("daftar pustaka"))
#v(2.4em)
#show bibliography: set par(first-line-indent: 0pt, justify: false)
#bibliography("Laporan_Magang.bib", title: none, style: "apa")
#pagebreak()

//---------- Lampiran (di luar bab: nomor urut biasa)
#set figure(numbering: "1")
#heading(upper("lampiran"))
#for (i, l) in json("data/lampiran.json").enumerate() { if i > 0 { pagebreak() }; blok(l) }
