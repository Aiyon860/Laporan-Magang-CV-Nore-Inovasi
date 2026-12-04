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

#set grid(
  // stroke: black // debugging
)

#set heading(numbering: "1.")

#let filename = "Laporan Magang_Daniel Adi Pratama_TI-4A"

//---------- Global Variables
// fs = font_size
#let title_fs = 14pt;
#let cover_fs = 14pt;
#let halaman_pengesahan_fs = 12pt;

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

//---------- Halaman Pengesahan Institusi (1/2)
#set text(size: halaman_pengesahan_fs)
#set par(justify: false)

#stack(
  dir: ttb,
  spacing: 3.6em,

  align(center)[
    #show text: set block(below: 5em)
    #upper[
      #text("halaman pengesahan institusi", weight: "bold", size: title_fs)
    ]
  ],

  grid(
    columns: (0.4fr, auto, 1fr),
    column-gutter: 1em,
    row-gutter: 1.4em,

    [Tempat Magang],[:],[CV Nore Inovasi],
    [Topik/Objek Magang],[:],[ON THE WAY MASIH BINGUNG NYARI JUDUL CV NORE INOVASI],
    [Waktu Pelaksanaan],[:],[3 Agustus 2025 - 31 Desember 2026],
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

  align(center)[
    #show text: set block(below: 5em)
    #upper[
      #text("halaman pengesahan industri", weight: "bold", size: title_fs)
    ]
  ],

  grid(
    columns: (0.4fr, auto, 1fr),
    column-gutter: 1em,
    row-gutter: 1.4em,

    [Tempat Magang],[:],[CV Nore Inovasi],
    [Topik/Objek Magang],[:],[ON THE WAY MASIH BINGUNG NYARI JUDUL CV NORE INOVASI],
    [Waktu Pelaksanaan],[:],[3 Agustus 2025 - 31 Desember 2026],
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
