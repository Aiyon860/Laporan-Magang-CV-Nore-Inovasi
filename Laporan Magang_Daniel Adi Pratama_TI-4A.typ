//---------- Setup/Preset
#set page(
  paper: "a4",
  columns: 1,
  margin: (left: 4cm, top: 3cm, right: 3cm, bottom: 3cm)
)

#set text(
  font: "Times New Roman",
  size: 12pt,
  lang: "id",
)

#set figure(
  numbering: "1.1",
  gap: 1.2em,
)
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

// List (o & u)
#set enum(
  spacing: 1.8em,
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

// Dates Helper
#let bulan = ("Januari", "Februari", "Maret", "April", "Mei", "Juni",
  "Juli", "Agustus", "September", "Oktober", "November", "Desember")

#let tanggal(a) = {
  let nama(d) = bulan.at(d.month() - 1)
  [#a.day() #nama(a) #a.year()]
}

#let rentang(a, b) = {
  let nama(d) = bulan.at(d.month() - 1)
  if a.year() != b.year() {
    [#a.day() #nama(a) #a.year() --\ #b.day() #nama(b) #b.year()]
  } else if a.month() != b.month() {
    [#a.day() #nama(a) --\ #b.day() #nama(b) #b.year()]
  } else {
    [#a.day() -- #b.day() #nama(a) #b.year()]
  }
}

#let tgl(s) = {
  let (y, m, d) = s.split("-").map(int)
  datetime(year: y, month: m, day: d)
}

// Sel tabel jadwal: satu baris per proyek, tanggal di-rowspan per minggu
#let jadwal_magang_cells(data) = {
  let cells = ()
  for minggu in data {
    let t = minggu.tanggal
    let tanggal_teks = if "selesai" in t { rentang(tgl(t.mulai), tgl(t.selesai)) } else { tanggal(tgl(t.mulai)) }
    let n = minggu.proyek.len()
    for (i, p) in minggu.proyek.enumerate() {
      cells.push(table.cell(list(..p.aktivitas.map(a => eval(a, mode: "markup")))))
      cells.push(table.cell(p.nama))
      if i == 0 { cells.push(table.cell(rowspan: n, breakable: false, tanggal_teks)) }
    }
  }
  cells
}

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
  pembimbing_magang: "Erditya Lintang Alifansyah",
)

#set document(title: filename, author: laporan_data.nama)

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

  par("Telah menyelesaikan magang beserta laporannya dengan baik untuk melengkapi persyaratan menyelesaikan Tugas Akhir Program Sarjana Terapan Politeknik Negeri Semarang."),

  grid(
    columns: (1fr, 1fr),
    row-gutter: 0.8em,
    column-gutter: 3em,
    rows: (auto, 10%, auto, 8%, auto, auto, 10%, auto),

    [],[Semarang, Januari 2027 \ Penyusun],
    [],[],
    [],[#underline(text(laporan_data.nama, weight: "bold")) \ NIM #laporan_data.nim],
    [],[],
    [Mengetahui, \ Koordinator Program Studi],[Menyetujui, \ Dosen Pembimbing],
    [#laporan_data.prodi],[],
    [],[],
    [#underline(text(laporan_data.koor_prodi.nama, weight: "bold")) \ NIP. #laporan_data.koor_prodi.nip],[#underline(text(laporan_data.dosen_pembimbing.nama, weight: "bold")) \ NIP. #laporan_data.dosen_pembimbing.nip]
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

  par("Telah menyelesaikan magang beserta laporannya dengan baik untuk melengkapi persyaratan menyelesaikan Tugas Akhir Program Sarjana Terapan Politeknik Negeri Semarang."),

  grid(
    columns: (1fr, 1fr),
    row-gutter: 0.8em,
    column-gutter: 3em,
    rows: (auto, 10%, auto, 8%, auto, 10%, auto),

    [],[Semarang, Januari 2027 \ Penyusun],
    [],[],
    [],[#underline(text(laporan_data.nama, weight: "bold")) \ NIM #laporan_data.nim],
    [],[],
    [Mengetahui, \ #laporan_data.pimpinan_perusahaan.jabatan #laporan_data.tempat_magang],[Menyetujui, \ Pembimbing Industri],
    [],[],
    [#underline(text(laporan_data.pimpinan_perusahaan.nama, weight: "bold"))],[#underline(text(laporan_data.pembimbing_magang, weight: "bold"))]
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

    par[Puji syukur penulis panjatkan kepada Tuhan Yang Maha Esa atas segala rahmat dan karunia-Nya, sehingga penulis dapat menyelesaikan pelaksanaan kerja praktik dan penyusunan laporan magang yang berjudul [JUDUL LAPORAN MAGANG] dengan baik. Laporan ini disusun sebagai salah satu syarat kelulusan pada Program Studi Teknologi Rekayasa Komputer, Program Diploma IV, Politeknik Negeri Semarang. Kegiatan magang dilaksanakan di CV Nore Inovasi dengan posisi sebagai Backend Developer. Melalui kegiatan ini, penulis memperoleh pengalaman di bidang pengembangan perangkat lunak serta pemeliharaan (maintenance) perangkat lunak.],

    par[Dalam pelaksanaan magang dan penyusunan laporan ini, penulis mendapat banyak bantuan, bimbingan, dan dukungan dari berbagai pihak. Oleh karena itu, penulis mengucapkan terima kasih kepada:],

    pad(left: 1em)[
      + Tuhan Yang Maha Esa atas kesehatan, kekuatan, dan kelancaran selama kegiatan magang berlangsung.
      + Kedua orang tua yang selalu memberikan doa, dukungan, dan semangat. Bapak Dr. Garup Lambang Goro, S.T., M.T., selaku Direktur Politeknik Negeri Semarang.
      + Bapak Yusnan Badruzzaman, S.T., M.Eng., selaku Ketua Jurusan Teknik Elektro Politeknik Negeri Semarang.
      + Bapak Kuwat Santoso, S.Kom., M.Kom., selaku Ketua Program Studi Teknologi Rekayasa Komputer Politeknik Negeri Semarang, yang telah membantu menjawab berbagai pertanyaan penulis serta memberikan arahan dan bimbingan akademis terkait pelaksanaan magang.
      + Bapak Dr. Sukamto, S.Kom., M.T., selaku dosen pembimbing magang, yang telah memberikan informasi, arahan, dan bimbingan akademis selama kegiatan magang dan penyusunan laporan ini.
      + Bapak Noer Tjahja Moekthi Prajitno, S.T., M.Sc., selaku CEO CV Nore Inovasi, yang telah memberikan kesempatan kepada penulis untuk melaksanakan dan berpartisipasi dalam kegiatan magang di perusahaan.
      + Bapak Erditya Lintang Alifansyah, selaku pendamping magang di bagian backend CV Nore Inovasi, yang telah memberikan arahan serta menjadi mentor yang sangat membimbing selama penulis menjalani magang.
      + Teman-teman seangkatan Program Studi Teknologi Rekayasa Komputer atas kebersamaan dan dukungannya.
      + Semua pihak lain yang tidak dapat penulis sebutkan satu per satu.
    ],
  ),

  grid(
    columns: (1fr, 1fr, auto),
    row-gutter: 0.8em,
    rows: (auto, 10%, auto),

    [],[],[Semarang, Januari 2027 \ Penulis],
    [],[],[],
    [],[],[#underline(text(laporan_data.nama, weight: "bold")) \ NIM #laporan_data.nim],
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
#set par(
  first-line-indent: (amount: 0.5in, all: true),
)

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

  stack(
    spacing: 2.4em,

    stack(
      spacing: 1.6em,
      [== #capitalize[latar belakang]],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[ruang lingkup]],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[tujuan]],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[manfaat]],
      par[#lorem(30)],
      [=== #capitalize[bagi mahasiswa]],
      par[#lorem(30)],
      [=== #capitalize("bagi " + laporan_data.tempat_magang)],
      par[#lorem(30)],
      [=== #capitalize("bagi " + laporan_data.kampus)],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[tempat dan waktu pelaksanaan]],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[metodologi]],
      par[#lorem(30)],
      [=== #capitalize[metode interview]],
      par[#lorem(30)],
      [=== #capitalize[metode literatur]],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[sistematika]],
      par[#lorem(30)],
    ),
  )
)

#pagebreak()

//---------- Bab 2 Gambaran Umum Perusahaan
#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("gambaran umum perusahaan")),

  stack(
    spacing: 2.4em,

    stack(
      spacing: 1.6em,
      [== #capitalize[deskripsi pelaksanaan magang]],
      par[#lorem(30)]
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[deskripsi singkat perusahaan]],
      par[#lorem(30)]
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[visi dan misi]],
      par[#lorem(30)],
      [=== #capitalize[visi]],
      par[#lorem(30)],
      [=== #capitalize[misi]],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[struktur organisasi]],
      par[#lorem(30)]
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[lokasi perusahaan]],
      par[#lorem(30)]
    ),
  )
)

#pagebreak()

//---------- Bab 3 Pelaksanaan Magang
#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("pelaksanaan magang")),

  stack(
    spacing: 2.4em,

    stack(
      spacing: 1.6em,
      [== #capitalize[deskripsi pelaksanaan magang]],
      par[#lorem(30)],
      figure(
        table(
          columns: (1fr, 0.75fr, 0.75fr),
          table.header[*Aktivitas / Task*][*Proyek*][*Rentang Tanggal Pengerjaan*],
          ..jadwal_magang_cells(json("tabel_jadwal_magang.json")),
        ),
        kind: table,
        caption: "Tabel Jadwal Magang",
      )
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[dasar teori]],
      par[#lorem(30)]
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[analisis masalah]],
      par[#lorem(30)]
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[implementasi]],
      par[#lorem(30)]
    ),
  )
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
      par[#lorem(30)]
    ),
    stack(
      spacing: 1.6em,
      [== #capitalize[saran]],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [=== #capitalize("bagi mahasiswa (adik tingkat)")],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [=== #capitalize("bagi program studi (" + laporan_data.kampus + ")")],
      par[#lorem(30)],
    ),
    stack(
      spacing: 1.6em,
      [=== #capitalize("bagi mahasiswa (" + laporan_data.tempat_magang + ")")],
      par[#lorem(30)],
    )
  )
)

#pagebreak()

//---------- Daftar Pustaka
#set heading(numbering: none)

#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("daftar pustaka")),
)

#pagebreak()

//---------- Lampiran
#stack(
  dir: ttb,
  spacing: 3.6em,

  heading(upper("lampiran")),
)
