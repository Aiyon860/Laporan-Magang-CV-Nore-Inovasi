//---------- Setup/Preset
#set page(
  paper: "a4",
  columns: 1,
  margin: auto,
)

#set text(
  font: "Times New Roman",
  size: 12pt,
)

#set par(
  justify: true,
  leading: 1.15em
)

#set figure(
  numbering: "1."
)

#set grid(
  // stroke: black // debugging
)

#show outline: it => {
  show heading: set align(center)
  show heading: set block(below: 3.6em)
  set heading(outlined: true)
  it
}

#let lampiran(body, caption: none, ..args) = figure(
  body,
  kind: "lampiran",
  supplement: [Lampiran],
  caption: caption,
  ..args
)

#let capitalize(s) = {
  if type(s) != str {
    s = s.text
  }
  s.split(" ").map(w => {
    let cs = w.clusters()
    let first_letter_idx = 0
    for c in cs {
      if c.match(regex("^[a-zA-Z]$")) != none {
        break
      }
      first_letter_idx += 1
    }
    if first_letter_idx == cs.len() { return w }
    cs.slice(0, first_letter_idx).join("") + upper(cs.at(first_letter_idx)) + cs.slice(first_letter_idx + 1).join("")
  }).join(" ")
}

#show heading.where(level: 1): set align(center)
#show heading: set text(size: 12pt)

#let filename = "Laporan Magang_Daniel Adi Pratama_TI-4A"

//---------- Global Variables
// fs = font_size
#let title_fs = 14pt;
#let cover_fs = 14pt;

#let laporan_data = (
  judul: "LAPORAN MAGANG

  ON THE WAY MASIH BINGUNG NYARI JUDUL
  CV NORE INOVASI",

  nama: "Daniel Adi Pratama",
  nim: "4.33.23.0.07",
  prodi: "Teknologi Rekayasa Komputer",
  jurusan: "Teknik Elektro",
  kampus: "Politeknik Negeri Semarang",
  tahun: 2027,

  tempat_magang: "CV Nore Inovasi",
  mulai_magang: "3 Agustus 2026",
  selesai_magang: "31 Desember 2026",

  koor_prodi: (
    nama: "Kuwat Santoso, S.Kom., M.Kom.",
    nip: 198407192019031008
  ),
  dosen_pembimbing: (
    nama: "Dr. Sukamto, S.Kom., M.T.",
    nip: 197101172003121001
  ),

  pimpinan_perusahaan: (
    "nama": "Noer Tjahja Moekthi Prajitno, S.T., M.Sc.",
    "jabatan": "CEO"
  ),
  pembimbing_magang: "Erditya Lintang Alifansyah"
)

#set document(title: filename, author: laporan_data.nama)

//---------- Cover
#page()[
  #set align(center + horizon)
  #set text(size: cover_fs)
  #show title: set text(size: cover_fs)

  #stack(
    dir: ttb,
    spacing: 5em,

    title(laporan_data.judul),
    image("Logo_Polines.png", scaling: "smooth", height: 25%),

    block[
      Disusun oleh: \
      #laporan_data.nama \
      NIM #laporan_data.nim \
    ],
    block[
      #set text(weight: "bold")

      #upper("Program Studi " + laporan_data.prodi) \
      #upper("Jurusan " + laporan_data.jurusan) \
      #upper(laporan_data.kampus) \
      #laporan_data.tahun
    ]
  )
]

//---------- Halaman Pengesahan, Kata Pengantar, Daftar Isi, Daftar Gambar, Daftar Tabel, Daftar Lampiran
#set page(numbering: "i")
#show heading.where(level: 1): set text(size: 14pt)

//---------- Halaman Pengesahan Institusi (1/2)
#set par(justify: false)

#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper[halaman pengesahan institusi]),

  grid(
    columns: (0.4fr, auto, 1fr),
    column-gutter: 1em,
    row-gutter: 1.4em,

    [Tempat Magang],[:],[CV Nore Inovasi],
    [Topik/Objek Magang],[:],[ON THE WAY MASIH BINGUNG NYARI JUDUL CV NORE INOVASI],
    [Waktu Pelaksanaan],[:],[#laporan_data.mulai_magang - #laporan_data.selesai_magang],
  ),

  text("Telah menyelesaikan magang beserta laporannya dengan baik untuk melengkapi persyaratan menyelesaikan Tugas Akhir Program Sarjana Terapan Politeknik Negeri Semarang."),

  grid(
    columns: (1fr, 5%, 1fr),
    rows: (auto, 10%, auto, 8%, auto, 10%, auto),

    [],[],[Semarang, Januari 2027 \ Penyusun],
    [],[],[],
    [],[],[#underline(text(laporan_data.nama, weight: "bold")) \ NIM #laporan_data.nim],
    [],[],[],
    [Mengetahui, \ Koordinator Program Studi \ #laporan_data.prodi],[],[Menyetujui, \ Dosen Pembimbing],
    [],[],[],
    [#underline(text(laporan_data.koor_prodi.nama, weight: "bold")) \ NIP. #laporan_data.koor_prodi.nip],[],[#underline(text(laporan_data.dosen_pembimbing.nama, weight: "bold")) \ NIP. #laporan_data.dosen_pembimbing.nip]
  )
)

#pagebreak()

//---------- Halaman Pengesahan Industri (2/2)
#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper[halaman pengesahan industri]),

  grid(
    columns: (0.4fr, auto, 1fr),
    column-gutter: 1em,
    row-gutter: 1.4em,

    [Tempat Magang],[:],[CV Nore Inovasi],
    [Topik/Objek Magang],[:],[ON THE WAY MASIH BINGUNG NYARI JUDUL CV NORE INOVASI],
    [Waktu Pelaksanaan],[:],[#laporan_data.mulai_magang - #laporan_data.selesai_magang],
  ),

  text("Telah menyelesaikan magang beserta laporannya dengan baik untuk melengkapi persyaratan menyelesaikan Tugas Akhir Program Sarjana Terapan Politeknik Negeri Semarang."),

  grid(
    columns: (1fr, 5%, 1fr),
    rows: (auto, 10%, auto, 8%, auto, 10%, auto),

    [],[],[Semarang, Januari 2027 \ Penyusun],
    [],[],[],
    [],[],[#underline(text(laporan_data.nama, weight: "bold")) \ NIM #laporan_data.nim],
    [],[],[],
    [Mengetahui, \ #laporan_data.pimpinan_perusahaan.jabatan #laporan_data.tempat_magang],[],[Menyetujui, \ Pembimbing Industri],
    [],[],[],
    [#underline(text(laporan_data.pimpinan_perusahaan.nama, weight: "bold"))],[],[#underline(text(laporan_data.pembimbing_magang, weight: "bold"))]
  )
)

#pagebreak()

//---------- Kata Pengantar
#set par(justify: true)

#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper[kata pengantar]),

  stack(
    spacing: 2em,

    text[Puji syukur kehadirat Tuhan Yang Maha Esa atas segala rahmat dan karunia-Nya sehingga penulis dapat menyelesaikan laporan magang di #laporan_data.tempat_magang dengan judul “ON THE WAY MASIH BINGUNG NYARI JUDUL #laporan_data.tempat_magang”. Laporan magang ini disusun berdasarkan hasil kegiatan magang di #laporan_data.tempat_magang yang dilaksanakan pada tanggal #laporan_data.mulai_magang hingga #laporan_data.selesai_magang. ......],

    text[Dalam proses pelaksanaan magang dan penyusunan laporan ini, penulis mendapat
    banyak bantuan, dukungan, dan bimbingan dari berbagai pihak. Pada kesempatan
    ini, penulis menyampaikan ucapan terima kasih kepada:],

    pad(left: 1em)[
      + efefe
      + efef
      + efe
      + f
      + ef
      + ef
      + ef
      + ef
      + ef
      + ef
      + e
      + fe
      + fgf
      + fgf
      + gf
      + gf
    ],

    grid(
      columns: (1fr, 1fr, auto),
      rows: (auto, 10%, auto),

      [],[],[Semarang, Januari 2027 \ Penulis],
      [],[],[],
      [],[],[#underline(text(laporan_data.nama, weight: "bold")) \ NIM #laporan_data.nim],
    )
  )
)

#pagebreak()

//---------- Daftar Isi
#outline(
  title: [#upper[daftar isi]],
  indent: level => 1.4em * level, // level mulai dari 0 (BAB = 0)
)

#pagebreak()

//---------- Daftar Gambar
#outline(
  title: [#upper[daftar gambar]],
  target: figure.where(kind: image)
)

#pagebreak()

//---------- Daftar Tabel
#outline(
  title: [#upper[daftar tabel]],
  target: figure.where(kind: table)
)

#pagebreak()

//---------- Daftar Lampiran
#outline(
  title: [#upper[daftar lampiran]],
  target: figure.where(kind: "lampiran")
)

//---------- Inti
#set page(numbering: "1")
#counter(page).update(1)

// (1, 1, 1) or (1)
#set heading(numbering: (..n) => if n.pos().len() == 1 {
  [BAB #numbering("I", ..n)]
} else {
  numbering("1.1", ..n)
})
#show heading.where(level: 1): it => context {
  if it.numbering == none {
    return align(center)[#upper(it.body)]
  }

  let n = counter(heading).at(it.location()).first()
  align(center)[#numbering(it.numbering, n) \ #upper(it.body)]
}

//---------- Bab 1 Pendahuluan
#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("pendahuluan")),

  [
    == #capitalize[latar belakang]
    == #capitalize[ruang linkgup]
    == #capitalize[tujuan]

    == #capitalize[manfaat]
    === #capitalize[bagi mahasiswa]
    === #capitalize("bagi " + laporan_data.tempat_magang)
    === #capitalize("bagi " + laporan_data.kampus)

    == #capitalize[tempat dan waktu pelaksanaan]

    == #capitalize[metodologi]
    === #capitalize[metode interview]
    === #capitalize[metode literatur]

    == #capitalize[sistematika]
  ]
)

#pagebreak()

//---------- Bab 2 Gambaran Umum Perusahaan
#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("gambaran umum perusahaan")),

  [
    == #capitalize[deskripsi singkat perusahaan]

    == #capitalize[visi dan misi]
    === #capitalize[visi]
    === #capitalize[misi]

    == #capitalize[struktur organisasi]
    == #capitalize[lokasi perusahaan]
  ]
)

#pagebreak()

//---------- Bab 3 Pelaksanaan Magang
#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("pelaksanaan magang")),

  [
    == #capitalize[deskripsi pelaksanaan magang]
    == #capitalize[dasar teori]
    == #capitalize[analisis masalah]
    == #capitalize[implementasi]
  ]
)

#pagebreak()

//---------- Bab 4 Penutup
#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("penutup")),

  stack(
    spacing: 2.4em,

    stack(
      spacing: 1.6em,
      [== #capitalize[kesimpulan]],
      [#lorem(30)]
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[saran]],
      [#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [=== #capitalize("bagi mahasiswa (adik tingkat)")],
      [#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [=== #capitalize("bagi program studi (" + laporan_data.kampus + ")")],
      [#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [=== #capitalize("bagi mahasiswa (" + laporan_data.tempat_magang + ")")],
      [#lorem(30)],
    )
  )
)

#pagebreak()

//---------- Bab 5 Daftar Pustaka
#set heading(numbering: none)

#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("daftar pustaka")),
)

#pagebreak()

//---------- Bab 5 Daftar Pustaka
#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("lampiran")),
)
