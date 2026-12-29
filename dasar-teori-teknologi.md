# Daftar Teknologi Essential untuk Bab Dasar Teori

Sumber: `composer.json`, `composer.lock`, `package.json`, `.env.example`, `Dockerfile`. Versi = versi terpasang di `composer.lock`.

## 1. Gambaran Proyek

| Proyek | Fungsi | Laravel | PHP |
|---|---|---|---|
| ticketing | Manajemen proyek internal: papan kanban (Patchlist/Card), poin kinerja kolaborator untuk pelaporan HR | 6.20.45 | 8.2 |
| yuapp_backend | API + web e-commerce: customer, keranjang, order, invoice, klaim, promo, ongkir | 8.83.27 | 8.2 |
| mmb | Backend operasional gudang: box, pallet, receiving, QC, finished goods; API untuk aplikasi mobile | 8.83.27 | 8.2 |

Ketiganya: monolit Laravel, tampilan Blade server-rendered (bukan SPA), basis data MySQL.

## 2. Teknologi Inti (dipakai ketiga proyek) -> wajib ada di Dasar Teori

| # | Teknologi | Peran di proyek | Rujukan |
|---|---|---|---|
| 1 | PHP 8.2 | Bahasa pemrograman sisi server | php.net/docs.php |
| 2 | Laravel (6 / 8) | Framework utama: routing, middleware, Eloquent ORM, migration & seeder, Blade, queue/job, Artisan | laravel.com/docs |
| 3 | MVC | Pola arsitektur: Model (`app/Model`/`app/Models`), View (Blade), Controller (+ `Services`, `Jobs`, `Exports`, `Imports`) | laravel.com/docs/controllers |
| 4 | MySQL / RDBMS | Penyimpanan data; konvensi tabel `t_` (data) dan `m_` (master), soft delete | dev.mysql.com/doc |
| 5 | REST API (HTTP + JSON) | Endpoint untuk aplikasi mobile/klien (`Api/*ApiController`) | developer.mozilla.org (HTTP) |
| 6 | Laravel Passport (OAuth2) | Autentikasi API berbasis token (v9.4 ticketing; v10.4 yuapp, mmb). Memakai JWT (`lcobucci/jwt`) di dalamnya | laravel.com/docs/8.x/passport |
| 7 | Composer | Manajemen dependensi PHP | getcomposer.org/doc |
| 8 | Git | Kontrol versi, branch fitur / worktree | git-scm.com/doc |
| 9 | Node.js, npm, Laravel Mix (Webpack) | Build aset CSS/JS | laravel-mix.com |
| 10 | HTML, CSS, JavaScript | Antarmuka web | developer.mozilla.org |
| 11 | Bootstrap | Layout & komponen UI | getbootstrap.com |
| 12 | jQuery + AJAX (Axios) | Interaksi dinamis & pemanggilan endpoint | jquery.com, axios-http.com |
| 13 | DataTables (`yajra/laravel-datatables-oracle` 9.21.2) | Tabel data server-side (default) / client-side (<1000 baris) | datatables.net, yajra.dev |
| 14 | Select2 | Dropdown pencarian (paling banyak dipakai di view) | select2.org |
| 15 | Summernote | Editor teks kaya (rich text) | summernote.org |
| 16 | Laravel Excel (maatwebsite/excel 3.1.x) | Import/export XLSX (folder `Exports`, `Imports`) | docs.laravel-excel.com |
| 17 | DomPDF (barryvdh/laravel-dompdf 2.x) | Cetak PDF (invoice, laporan) | github.com/barryvdh/laravel-dompdf |
| 18 | Intervention Image 2.7 | Resize/kompresi gambar upload | image.intervention.io/v2 |
| 19 | Guzzle 7 | HTTP client untuk integrasi API pihak ketiga | docs.guzzlephp.org |
| 20 | Queue & Worker | Proses latar belakang (default `sync`; `database` di staging/production) | laravel.com/docs/queues |
| 21 | PHPUnit (+ Mockery) | Pengujian Unit/Feature | phpunit.de |

## 3. Teknologi Spesifik per Proyek

| Teknologi | Proyek | Peran |
|---|---|---|
| Docker, Docker Compose, Nginx, PHP-FPM, Supervisor | ticketing | Kontainerisasi multi-stage (node-builder, composer-builder, php-fpm alpine) |
| Google API Client 2.14 (Search Console) | ticketing, yuapp | Integrasi Google (kelas `Google_Service_Webmasters` di ticketing) |
| AWS SDK for PHP + Flysystem S3 (Amazon S3) | ticketing (+ kredensial AWS di yuapp) | Penyimpanan file di cloud |
| Push notification (device token; APNs via `edamov/pushok` 0.14.1) | ticketing (device token), yuapp (APNs) | Notifikasi ke perangkat |
| SiCepat API | yuapp | Cek ongkir/pickup (kalkulator estimasi biaya kirim) |
| LibreTranslate / `stichoza/google-translate-php` | yuapp | Terjemahan otomatis (ulasan) |
| FFmpeg (job `CompressClaimVideo`) | yuapp | Kompresi video klaim |
| Swagger/OpenAPI (`darkaonline/l5-swagger` 8.6.5) | yuapp, mmb | Dokumentasi API otomatis |
| mPDF 8.2.7 | mmb | Cetak PDF alternatif |
| Simple QrCode 4.2.0 | ticketing, mmb | Pembuatan QR code |
| Lerd | yuapp, mmb (`.lerd.yaml`) | Lingkungan pengembangan lokal (opsional disebut) |

## 4. Dibuang karena tidak terbukti / marginal

- Vue: hanya `vue-template-compiler` di ticketing, tidak ada `new Vue`/komponen di `resources`/`public/js` -> jangan masukkan.
- Pusher/Broadcasting: konfigurasi bawaan, driver `log` -> jangan masukkan.
- Midtrans/Xendit/payment gateway: tidak ditemukan di config -> jangan masukkan.
- Carbon, Faker, Tinker, Log Viewer, CORS: pustaka pendukung, cukup satu kalimat jika perlu.

## 5. Saran Struktur Subbab Dasar Teori

1. Bahasa & framework: PHP, Laravel, MVC, Composer
2. Basis data: MySQL, Eloquent ORM, migration, soft delete
3. API & autentikasi: REST, JSON, OAuth2/Passport, Swagger
4. Antarmuka: HTML/CSS/JS, Bootstrap, jQuery/AJAX, DataTables, Select2, Summernote, Laravel Mix
5. Pustaka fungsional: Laravel Excel, DomPDF/mPDF, Intervention Image, QR Code, Guzzle
6. Proses latar belakang & integrasi: Queue/Worker, S3, Google API, push notification, SiCepat
7. Pengembangan & pengujian: Git, PHPUnit, Docker
