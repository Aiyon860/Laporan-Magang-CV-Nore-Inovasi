// Komponen dan helper laporan. Konten (teks, daftar, jadwal) ada di folder data/.

#import "@preview/treet:0.1.1": tree-list

#let laporan = json("data/metadata.json")

// ---------- Template teks
// Data bersarang diratakan: (koor_prodi: (nama: "X")) -> ("koor_prodi.nama": "X")
#let ratakan(d, awalan: "") = {
  let hasil = (:)
  for (k, v) in d {
    if type(v) == dictionary {
      hasil += ratakan(v, awalan: awalan + k + ".")
    } else {
      hasil.insert(awalan + k, str(v))
    }
  }
  hasil
}
#let variabel = ratakan(laporan)

// Ganti {kunci} dengan nilainya dari data/metadata.json
#let isi(s) = variabel.pairs().fold(s, (acc, (k, v)) => acc.replace("{" + k + "}", v))

// Teks JSON jadi konten Typst (boleh pakai markup seperti _miring_)
#let teks(s) = eval(isi(s), mode: "markup")

// Nomor figure "<bab>.<urutan di bab>", mis. 2.3; dipakai di caption dan daftar gambar/tabel/lampiran
#let nomor_figure(n) = numbering("1.1", counter(heading).get().first(), n)

// ---------- Figure (gambar, tabel, lampiran)
// Gambar: file di folder gambar/. g: {gambar: "nama.png", caption, lebar?: persen}
// label?: nama label agar bisa dirujuk dengan @nama di teks
#let figure_gambar(g) = [#figure(
  image("gambar/" + g.gambar, width: g.at("lebar", default: 80) * 1%),
  caption: teks(g.caption),
)#if "label" in g { label(g.label) }]

// Pohon direktori (paket treet). p: {pohon: {nama: {anak..}}, caption}; daun = null
// treet butuh list.item langsung di dalam urutan konten, bukan list() bersarang
#let simpul(d) = d.pairs().map(((k, v)) => list.item((raw(k), ..if type(v) == dictionary { ([ ], ..simpul(v)) }).join()))
#let figure_pohon(p) = [#figure(
  align(center, box(align(left, text(size: 0.9em, par(first-line-indent: 0pt, tree-list(marker-font: "JetBrains Mono NL", simpul(p.pohon).fold([ ], (acc, x) => acc + x))))))),
  kind: image,
  supplement: [Gambar],
  caption: teks(p.caption),
)#if "label" in p { label(p.label) }]

// Potongan kode: file di folder kode/. k: {kode: "nama.json", bahasa?: (default: ekstensi file), caption, label?}
// Masuk Daftar Gambar; boleh pecah antar halaman
#let figure_kode(k) = [#show figure: set block(breakable: true)
  #figure(
    block(
      width: 100%,
      fill: luma(245),
      stroke: 0.5pt + luma(200),
      inset: 0.8em,
      {
        set par(first-line-indent: 0pt)
        set text(size: 0.85em)
        align(left, raw(
          read("kode/" + k.kode),
          lang: k.at("bahasa", default: k.kode.split(".").last()),
          block: true,
        ))
      },
    ),
    kind: image,
    supplement: [Gambar],
    caption: teks(k.caption),
  )#if "label" in k { label(k.label) }]

// Lampiran: file di folder gambar/. l: {lampiran: "nama.png" | ["a.png", "b.png", ..], caption}
// Array file disusun ke bawah dalam satu halaman, tiap foto dimuat utuh di kotak setinggi sepertiga halaman
// Daftar lampiran membaca kind: "lampiran"
#let figure_lampiran(l) = figure(
  if type(l.lampiran) == array {
    stack(spacing: 0.8em, ..l.lampiran.map(f => box(width: 100%, height: 6.3cm, image("gambar/" + f, width: 100%, height: 100%, fit: "contain"))))
  } else { image("gambar/" + l.lampiran, width: 100%) },
  kind: "lampiran",
  supplement: [Lampiran],
  caption: teks(l.caption),
)

// Sel tabel: "teks" | ["poin", "poin"] (jadi daftar poin) | {isi, rowspan?, colspan?}
#let isi_sel(c) = if type(c) == array { list(..c.map(teks)) } else { teks(c) }
#let sel(c) = if type(c) == dictionary {
  table.cell(
    rowspan: c.at("rowspan", default: 1),
    colspan: c.at("colspan", default: 1),
    breakable: false,
    isi_sel(c.isi),
  )
} else { isi_sel(c) }

// t: {caption, kolom: [..], lebar?: [..], baris: [[sel, ..], ..], label?, rata?: "kiri"}
#let rata_kiri = (x, y) => if y == 0 { center + horizon } else { left + top }
#let figure_tabel(t) = [#show raw: set text(size: 0.85em)
  #figure(
  table(
    ..if t.at("rata", default: none) == "kiri" { (align: rata_kiri) },
    columns: t.at("lebar", default: t.kolom.map(_ => 1)).map(w => w * 1fr),
    table.header(..t.kolom.map(k => strong(teks(k)))),
    ..t.baris.map(r => r.map(sel)).flatten(),
  ),
  kind: table,
  caption: teks(t.caption),
)#if "label" in t { label(t.label) }]

// Daftar bernomor dari array string
#let daftar_nomor(items, indent: 1.5em) = pad(left: indent, enum(..items.map(teks)))

// Satu elemen isi: string = paragraf, objek = daftar / poin / paragraf tanpa indentasi / gambar / tabel / lampiran
#let blok(x) = {
  if type(x) == str {
    // Paragraf pengantar yang diakhiri ":" ditahan bersama elemen sesudahnya
    if x.ends-with(":") or x.ends-with(":*") { block(sticky: true, par(teks(x))) } else { par(teks(x)) }
  }
  else if "daftar" in x { daftar_nomor(x.daftar) }
  else if "poin" in x { pad(left: 1.5em, list(..x.poin.map(teks))) }
  else if "tanpa_indent" in x { par(first-line-indent: 0pt, teks(x.tanpa_indent)) }
  else if "tabel" in x { figure_tabel(x.tabel) }
  else if "gambar" in x { figure_gambar(x) }
  else if "pohon" in x { figure_pohon(x) }
  else if "kode" in x { figure_kode(x) }
  else if "lampiran" in x { figure_lampiran(x) }
  else { panic("elemen isi tidak dikenal: " + repr(x)) }
}

// ---------- Isi bab
// Susun elemen secara vertikal dengan jarak antar-elemen. Tidak memakai stack karena
// elemen setinggi halaman (gambar) di dalam stack bisa meluber dan menimpa teks.
#let susun(spasi, ..items) = for (i, x) in items.pos().enumerate() {
  if i > 0 { v(spasi, weak: true) }
  x
}

// Satu kelompok (judul + isinya) yang tidak boleh terpotong antar halaman
#let grup(..isi) = block(breakable: false, stack(spacing: 1.6em, ..isi))

// Isi satu bagian: paragraf, gambar, tabel, dan lampiran dari JSON, lalu daftar opsional.
// Judul + elemen pertama jadi satu grup yang tidak terpotong; sisanya mengalir.
// b: {judul, isi?: (string | {gambar} | {tabel} | {lampiran}), daftar?}
#let kelompok(level, b) = {
  let konten = b.at("isi", default: if "daftar" in b or "subbab" in b { () } else { (none,) })
  let item = konten.map(x => if x == none { par(lorem(30)) } else { blok(x) })
  if "daftar" in b { item.push(daftar_nomor(b.daftar)) }

  let judul = heading(level: level, teks(b.judul))
  // Judul ditahan bersama elemen pertama; sisanya mengalir agar subbab panjang bisa pecah halaman
  let i_pisah = calc.min(1, item.len())
  // Judul tanpa isi sendiri (hanya subbab) ditahan bersama subbab pertama
  if item.len() == 0 { block(sticky: true, judul) } else {
    susun(1.6em, grup(judul, ..item.slice(0, i_pisah)), ..item.slice(i_pisah))
  }
}

// Subbab level 3 beserta subbab level 4-nya
#let subbab(s) = susun(
  1.6em,
  kelompok(3, s),
  ..s.at("subbab", default: ()).map(x => kelompok(4, x)),
)

// Subbab level 2 beserta subbab level 3-nya. b: {judul, isi?, daftar?, subbab?}
#let bagian(b) = susun(
  1.6em,
  kelompok(2, b),
  ..b.at("subbab", default: ()).map(subbab),
)

#let bab(b) = susun(
  2.4em,
  heading(upper(b.judul)),
  susun(2.4em, ..b.bagian.map(bagian)),
)

// ---------- Halaman depan
#let penandatangan(nama, keterangan: none) = [
  #underline(text(nama.replace(" ", "\u{a0}"), weight: "bold"))#if keterangan != none [ \ #keterangan]
]

// Orang di blok tanda tangan; NIP hanya muncul kalau ada
#let orang_ttd(o) = penandatangan(o.nama, keterangan: if "nip" in o { "NIP. " + o.nip })

// mengetahui / menyetujui: (label: [..], orang: (nama:, nip?:))
#let halaman_pengesahan(judul, mengetahui, menyetujui, tanggal: none, kolom: (1fr, 1fr)) = stack(
  dir: ttb,
  spacing: 2.4em,

  heading(upper(judul)),

  grid(
    columns: (0.4fr, auto, 1fr),
    column-gutter: 1em,
    row-gutter: 1.4em,

    [Tempat Magang],[:],[#laporan.tempat_magang],
    [Topik/Objek Magang],[:],[#laporan.topik],
    [Waktu Pelaksanaan],[:],[#laporan.mulai_magang - #laporan.selesai_magang],
  ),

  par("Telah menyelesaikan magang beserta laporannya dengan baik untuk melengkapi persyaratan menyelesaikan Tugas Akhir Program Sarjana Terapan " + laporan.kampus + "."),

  6.5em,

  grid(
    columns: kolom,
    row-gutter: 0.8em,
    column-gutter: 3em,
    rows: (auto, 7%, auto, 6%, auto, 8%, auto),

    [],[#laporan.kota,#if tanggal != none [ #tanggal] \ Penyusun],
    [],[],
    [],[#penandatangan(laporan.nama, keterangan: "NIM " + laporan.nim)],
    [],[],
    mengetahui.label, menyetujui.label,
    [],[],
    orang_ttd(mengetahui.orang), orang_ttd(menyetujui.orang),
  )
)

// Daftar isi / gambar / tabel / lampiran
#let daftar(judul, ..args) = outline(title: [#upper(judul)], ..args)
