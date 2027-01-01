# Arah

Aplikasi web mobile-first untuk membantu keputusan investasi pribadi berdasarkan data, portofolio sendiri, dan catatan alasan.

Spesifikasi produk ada di [`docs/PRD.md`](docs/PRD.md). Brief ada di [`docs/BRIEF.md`](docs/BRIEF.md).

## Menjalankan secara lokal

1. Pasang dependensi:

```bash
npm install
```

2. Jalankan server pengembangan:

```bash
npm run dev
```

Buka [http://localhost:3000](http://localhost:3000).

Unit test helper uang dan tanggal:

```bash
npm test
```

Folder `homey-main/` hanya referensi arsitektur dan tidak dijalankan sebagai aplikasi Arah.

## Database lokal

Supabase lokal membutuhkan Docker. Di Windows, pasang [Docker Desktop](https://www.docker.com/products/docker-desktop/), aktifkan WSL2, lalu nyalakan Docker Desktop sampai statusnya running.

Setelah Docker siap:

```bash
npm run db:start
npm run db:reset
npm run db:types
```

`db:reset` menerapkan ulang file di `supabase/migrations`. `db:types` menulis tipe TypeScript ke `src/lib/database.types.ts`. Tipe itu baru boleh dipakai aplikasi setelah file ini benar-benar ter-generate dari database lokal.

Jika `docker` tidak dikenali atau `npm run db:start` gagal:

1. Buka PowerShell **sebagai Administrator**, lalu jalankan `wsl --install`. Restart komputer jika diminta.
2. Setelah masuk lagi, buka PowerShell biasa dan pastikan `wsl --status` tidak lagi bilang WSL belum terpasang.
3. Pasang Docker Desktop, misalnya dengan `winget install Docker.DockerDesktop`. Pilih backend WSL 2.
4. Buka Docker Desktop dan tunggu sampai status engine running.
5. Tutup terminal, buka lagi, lalu coba `docker --version`.
6. Jika Docker terpasang untuk semua pengguna tetapi perintah tidak dikenali, tambahkan `C:\Program Files\Docker\Docker\resources\bin` ke PATH. Jika terpasang per pengguna, cek `%LOCALAPPDATA%\Programs\DockerDesktop\resources\bin`.
7. Jalankan ulang `npm run db:start`, lalu `npm run db:reset` dan `npm run db:types`.
8. Jangan melewati RLS dan jangan menulis `database.types.ts` secara manual. RLS sudah ada di migrasi; yang belum bisa dijalankan hanya penerapan ke database lokal.

## Tabel dan policy

Setiap tabel bisnis memakai Row Level Security. Pengguna anon tidak mendapat akses. Anggota hanya melihat data `portfolio_id` miliknya.

| Tabel | Isi | Policy |
| --- | --- | --- |
| `portfolios` | Nama portofolio pribadi | Anggota boleh melihat dan mengubah namanya |
| `portfolio_members` | Satu user hanya satu portofolio | User hanya melihat keanggotaannya sendiri |
| `positions` | Posisi saham, reksa dana, pasar uang, obligasi | Anggota CRUD data portofolionya |
| `watchlist_items` | Aset yang dipantau | Anggota CRUD data portofolionya |
| `market_quotes` | Angka pasar plus sumber dan waktu update | Anggota CRUD data portofolionya |
| `briefings` | Briefing pagi/sore | Anggota CRUD data portofolionya |
| `briefing_points` | Poin ekonomi pada briefing, wajib ada sumber | Anggota CRUD data portofolionya |
| `position_analyses` | Analisis per posisi | Anggota CRUD data portofolionya |
| `decisions` | Jurnal keputusan | Anggota boleh melihat, menambah, menghapus; tidak mengubah diam-diam |
| `portfolio_snapshots` | Nilai portofolio saat briefing | Anggota boleh melihat dan menambah |

Portofolio baru dibuat lewat fungsi `create_portfolio`, yang sekaligus mencatat pemilik. Fungsi itu hanya boleh dipanggil pengguna yang sudah login.

Undangan anggota tidak ada di MVP, sesuai PRD.
