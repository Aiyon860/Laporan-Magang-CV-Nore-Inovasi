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
)

#set heading(numbering: "1.")

#let filename = "Laporan Magang_Daniel Adi Pratama_TI-4A"

//---------- Global Variables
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
)

#set document(title: filename, author: laporan_data.nama)

//---------- Cover
#page()[
  #set align(center + horizon)
  #set text(size: 14pt)
  #set par(leading: 1.25em)
  #show title: set text(size: 16pt)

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
      #set text(size: 16pt, weight: "bold")

      #upper("Program Studi " + laporan_data.prodi) \
      #upper("Jurusan " + laporan_data.jurusan) \
      #upper(laporan_data.kampus) \
      #laporan_data.tahun
    ]
  )
]
