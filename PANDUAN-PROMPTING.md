# Panduan prompting: bangun aplikasi seperti Homey dari nol

Dokumen ini adalah skrip langkah demi langkah. Tujuannya: mulai dari folder kosong sampai aplikasi web mobile-first yang kualitasnya mirip Homey (auth, ruang bersama, catatan harian, dashboard, keamanan data, UI Bahasa Indonesia).

Anda **tidak perlu menulis kode sendiri**. Salin setiap prompt ke chat agent (Cursor / Grok Build), tunggu selesai, centang kriteria, baru lanjut.

Satu-satunya bagian yang wajib Anda ubah ada di **Bagian A**. Prompt-prompt setelahnya membaca brief itu.

---

## Cara memakai

1. Buat folder proyek baru. Buka folder itu di Cursor.
2. Isi **Bagian A** di bawah. Ganti yang bertanda `[UBAH]`. Bagian `[TETAP]` boleh dibiarkan jika ingin hasil mirip Homey.
3. Jalankan **Prompt 0** agar agent menuliskan brief ke file.
4. Kerjakan prompt secara berurutan. **Satu prompt = satu percakapan baru** jika chat sebelumnya sudah panjang, supaya konteks tetap jelas.
5. Setelah setiap implementasi, agent harus memverifikasi di browser (lebar 375px) dan menjelaskan perubahan secara singkat untuk pemula.
6. Jangan loncat ke fitur “plus” sebelum MVP lulus checklist.

### Aturan emas saat prompting

- Minta **PRD dan aturan proyek dulu**, baru scaffold, baru fitur.
- **Satu fitur per prompt.** Jangan minta “buat semua fitur sekaligus”.
- Selalu lampirkan batasan: jangan tambah fitur di luar PRD, UI Bahasa Indonesia, mutasi lewat Server Actions, validasi Zod, RLS.
- Jika hasilnya kurang: kirim **Prompt koreksi** di akhir dokumen, jangan menulis ulang seluruh aplikasi.
- Jika agent berhenti di tengah: kirim `Lanjutkan implementasi sampai kriteria selesai prompt ini terpenuhi. Jangan menambah fitur baru.`

---

# Bagian A — Brief proyek (ubah di sini)

Salin blok ini, ganti nilai `[UBAH]`, lalu pakai di Prompt 0.

```text
=== BRIEF PROYEK ===

Nama aplikasi: [UBAH: Homey]
Tagline: [UBAH: Keuangan dan keseharian rumah tangga]
Jenis produk: [TETAP: aplikasi web mobile-first]
Bahasa UI: [TETAP: Bahasa Indonesia]
Zona waktu bisnis: [TETAP: Asia/Jakarta]
Mata uang: [TETAP: Rupiah, disimpan integer, tampil Rp15.000]

Masalah:
[UBAH: Keluarga mencatat uang, tagihan, dan belanja di catatan terpisah. Data tidak rapi, sulit dibagikan ke pasangan, tagihan rutin mudah terlewat.]

Pengguna utama:
[UBAH: Anggota rumah tangga — individu atau pasangan. HP adalah perangkat utama, desain mulai lebar 375px.]

Ruang bersama (siapa berbagi data):
[UBAH: Rumah tangga. Satu akun = satu rumah tangga. Maksimal 2 anggota di MVP. Pemilik mengundang pasangan lewat kode.]

Alur inti:
1. [UBAH: Daftar / masuk]
2. [UBAH: Buat rumah tangga atau gabung lewat undangan]
3. [UBAH: Catat pemasukan dan pengeluaran]
4. [UBAH: Kelola tagihan rutin dan reminder]
5. [UBAH: Isi daftar belanja bersama]
6. [UBAH: Lihat dashboard bulan ini]
7. [UBAH: Unduh CSV]

Fitur MVP (wajib, jangan ditambah tanpa diminta):
- [UBAH: Login email + kata sandi, daftar, keluar]
- [UBAH: Onboarding rumah tangga + kode undangan]
- [UBAH: Kategori pemasukan dan pengeluaran]
- [UBAH: Catat, ubah, hapus pemasukan dan pengeluaran]
- [UBAH: Tagihan rutin bulanan, tandai lunas]
- [UBAH: Reminder di dalam aplikasi]
- [UBAH: Satu daftar belanja bersama]
- [UBAH: Dashboard bulanan]
- [UBAH: Export CSV]

Di luar MVP (jangan dikerjakan sebelum diminta):
- [UBAH: Login sosial, notifikasi push, anggaran, grafik multi-bulan, OCR, integrasi bank, multi mata uang, aplikasi native]

Stack yang diinginkan:
[TETAP: Next.js App Router, TypeScript strict, Tailwind CSS, shadcn/ui, Supabase (Auth + Postgres + RLS), Zod]

Navigasi HP:
[UBAH: Bottom nav — Beranda, Transaksi, tombol + di tengah untuk catat transaksi, Reminder, Lainnya]

Kriteria selesai MVP:
[UBAH: Dua akun bisa berbagi satu rumah tangga. Transaksi bisa dicatat. Tagihan bisa ditandai lunas. Belanja bisa dicentang. Dashboard menampilkan total bulan berjalan. CSV bisa diunduh. Data rumah tangga A tidak terlihat oleh rumah tangga B. Semua alur selesai di lebar 375px dengan teks Bahasa Indonesia.]
```

### Contoh pengisian cepat jika proyek baru **bukan** keuangan rumah tangga

Ganti hanya konsep domain, pertahankan pola Homey:

| Pola Homey | Ganti dengan |
| --- | --- |
| Rumah tangga | Workspace / tim / keluarga / kelas |
| Pemasukan & pengeluaran | Catatan utama domain Anda |
| Kategori | Label / jenis catatan |
| Tagihan rutin | Item berulang domain Anda |
| Reminder | Pengingat jatuh tempo |
| Daftar belanja | Checklist bersama |
| Dashboard bulanan | Ringkasan periode |
| Export CSV | Unduhan data |
| Integer rupiah | Aturan angka domain Anda (tetap hindari float jika soal uang) |
| Asia/Jakarta | Zona waktu pengguna Anda |

Yang **jangan diubah** jika ingin arsitektur mirip Homey: App Router, Server Components, Server Actions, Zod, Supabase RLS, mobile-first 375px, satu ruang bersama per akun, UI Bahasa Indonesia.

---

# Bagian B — Prompt berurutan

Setiap prompt di bawah sudah lengkap. Tempel apa adanya **setelah** brief Bagian A tersimpan.

---

## Langkah 0 — Simpan brief ke repositori

**Kapan:** folder proyek masih kosong, atau baru berisi brief.

**Prompt:**

```text
Saya akan membangun aplikasi web dari nol. Brief lengkap ada di pesan ini / file yang saya lampirkan.

Tugas Anda SEKARANG hanya dokumentasi, belum scaffold kode:

1. Buat docs/BRIEF.md berisi brief yang saya berikan, dirapikan tanpa mengubah maksud.
2. Jangan membuat PRD dulu.
3. Jangan menambah fitur.
4. Balas dengan ringkasan 5–8 poin: nama, pengguna, ruang bersama, fitur MVP, yang di luar MVP, stack, kriteria selesai.

Jika brief kurang jelas di satu titik penting (siapa berbagi data, apa catatan utamanya, apa yang dihitung di dashboard), tanyakan maksimal 5 pertanyaan. Jika sudah cukup, jangan bertanya.
```

**Selesai jika:** `docs/BRIEF.md` ada, dan ringkasan agent cocok dengan niat Anda.

---

## Langkah 1 — Tulis PRD MVP

**Prompt:**

```text
Baca docs/BRIEF.md.

Tulis docs/PRD.md untuk MVP saja, dalam Bahasa Indonesia, dengan struktur:

1. Masalah
2. Tujuan produk
3. Pengguna dan konteks pakai
4. Ruang lingkup MVP — untuk SETIAP fitur tulis: harus ada, tidak termasuk MVP
5. Di luar MVP (tabel fitur + alasan ditunda)
6. Aturan data dan pengalaman (bahasa UI, format angka/uang, zona waktu, mobile-first 375px, area sentuh minimal 44px, isolasi data antar ruang bersama)
7. Alur pengguna utama (langkah bernomor)
8. Kriteria selesai MVP (checklist yang bisa diuji)
9. Non-tujuan rilis pertama

Aturan penulisan:
- Spesifik dan bisa diuji. Hindari kalimat kabur seperti "UI modern".
- Jangan memasukkan fitur di luar brief.
- Jangan menulis kode.
- Jangan memilih library di luar brief.

Setelah selesai, beri daftar asumsi yang Anda ambil.
```

**Selesai jika:** PRD bisa dibaca orang non-teknis, dan setiap fitur MVP punya batas “harus ada / tidak termasuk”.

**Koreksi umum:**

```text
PRD masih terlalu longgar di bagian [sebut fitur]. Perjelas field input, aksi pengguna, empty state, dan apa yang terjadi setelah simpan. Jangan menambah fitur baru.
```

---

## Langkah 2 — Kunci aturan proyek untuk agent

**Prompt:**

```text
Baca docs/PRD.md dan docs/BRIEF.md.

Buat dua file aturan yang akan selalu diikuti selama coding:

1) .cursor/rules/project.mdc
   - alwaysApply: true
   - Nama proyek, rujukan ke docs/PRD.md
   - Jangan menambah fitur di luar MVP tanpa diminta
   - Stack: Next.js App Router saja, TypeScript strict, Tailwind, shadcn/ui, Supabase, Zod
   - UI: mobile-first 375px, kontrol minimal 44x44px, semua teks UI Bahasa Indonesia
   - Uang (jika relevan): integer, tampilan Intl.NumberFormat id-ID
   - Tanggal: zona waktu di brief (Asia/Jakarta)
   - Arsitektur: Server Components default; 'use client' hanya untuk interaksi/hook/API browser
   - Mutasi: Server Actions + validasi Zod di server
   - Jangan fetch data di useEffect jika Server Component bisa
   - Keamanan: setiap tabel RLS; anggota hanya melihat data ruang bersamanya; secret hanya di server
   - Sebelum memakai API library, cek dokumentasi versi yang terpasang
   - Setelah mengubah kode, jelaskan singkat untuk developer pemula: apa, di mana, kenapa

2) README.md kerangka
   - Nama, satu paragraf, tautan ke PRD
   - Bagian "Menjalankan secara lokal" masih placeholder

Jangan scaffold Next.js dulu.
```

**Selesai jika:** membuka chat baru, aturan proyek sudah menempel otomatis.

---

## Langkah 3 — Scaffold aplikasi kosong yang bisa dijalankan

**Prompt:**

```text
Baca docs/PRD.md dan .cursor/rules/project.mdc.

Scaffold proyek Next.js App Router di folder ini (bukan Pages Router) dengan:
- TypeScript strict
- Tailwind CSS
- ESLint
- src/ directory
- alias impor @/
- shadcn/ui terpasang dan siap dipakai

Lalu:
1. Ganti halaman beranda menjadi placeholder Bahasa Indonesia: nama aplikasi + teks "Segera hadir".
2. Set <html lang="id">.
3. Tambah .env.example tanpa nilai rahasia.
4. Pastikan .gitignore mengabaikan .env.local dan node_modules.
5. Tulis di README cara npm install dan npm run dev.
6. Baca dokumentasi Next.js di node_modules/next/dist/docs/ untuk versi yang terpasang. Jangan memakai API yang sudah usang.
7. Jalankan server dev, buka http://localhost:3000, verifikasi halaman tampil di lebar 375px.
8. Jelaskan untuk pemula apa yang baru dibuat.

Jangan menambah auth atau database dulu.
Jangan menambah fitur produk.
```

**Selesai jika:** `npm run dev` jalan, halaman placeholder tampil, tidak ada error.

**Catatan Anda:** jika agent meminta konfirmasi perintah `create-next-app`, izinkan.

---

## Langkah 4 — Fondasi UI mobile (shell, tema, empty/error)

**Prompt:**

```text
Baca docs/PRD.md.

Bangun fondasi UI, BELUM fitur data:

- Layout kolom HP: max width sekitar 480px, di tengah, latar luar muted, latar dalam background. Desain mulai 375px.
- Header sederhana: nama aplikasi.
- Placeholder bottom navigation sesuai brief (item boleh belum berfungsi penuh, tapi struktur rute disiapkan).
- Komponen bersama: EmptyState, ErrorState, LoadingSkeleton. Semua teks Bahasa Indonesia.
- Dark mode mengikuti sistem, plus tombol ganti tema jika mudah.
- Area sentuh tombol minimal 44px.
- Safe area untuk HP (padding bawah navigasi).

Pakai Server Components secara default. Bottom nav boleh jadi Client Component karena butuh path aktif.

Verifikasi di browser lebar 375px: tidak perlu zoom, nav tidak menutupi konten.
Jelaskan untuk pemula.
Jangan sambungkan Supabase dulu.
```

**Selesai jika:** shell HP rapi, navigasi terlihat, empty/error/loading ada.

---

## Langkah 5 — Helper domain: uang, tanggal, format

Lewati langkah ini jika proyek Anda tidak memakai uang/tanggal. Jika domain lain, ganti “uang” dengan aturan angka domain Anda.

**Prompt:**

```text
Baca docs/PRD.md bagian aturan data.

Buat helper murni (tanpa UI) plus unit test Vitest:

1. src/lib/money.ts
   - Simpan dan hitung integer saja
   - formatRupiah memakai Intl.NumberFormat id-ID, contoh Rp15.000 dan -Rp15.000
   - Helper input digit untuk keypad jumlah (opsional tapi disarankan)

2. src/lib/dates.ts
   - "hari ini" dan "bulan ini" wajib zona waktu Asia/Jakarta, bukan zona waktu server
   - Validasi nilai bulan YYYY-MM
   - Rentang awal/akhir bulan

3. Script npm test
4. Tulis tes untuk kasus: pergantian bulan, Februari kabisat, format rupiah, tolak nilai bulan tidak valid

Jangan simpan uang sebagai float.
Jalankan npm test sampai lulus.
Jelaskan untuk pemula kenapa zona waktu dan integer penting.
```

**Selesai jika:** `npm test` hijau.

---

## Langkah 6 — Database lokal, skema, RLS

**Prompt:**

```text
Baca docs/PRD.md.

Siapkan Supabase lokal:
- Inisialisasi folder supabase/
- Dokumentasikan di README: butuh Docker, npm run db:start, db:reset, db:types
- Tambah script di package.json

Rancang skema MVP di SATU migrasi awal (nama ber-timestamp):

Wajib ada konsep:
- ruang bersama (contoh: households)
- keanggotaan (satu user hanya satu ruang bersama, kecuali PRD bilang lain)
- undangan
- tabel setiap fitur MVP yang menyimpan data
- created_at, dan household_id (atau setara) di setiap tabel data bisnis

Keamanan:
- Aktifkan RLS di SETIAP tabel
- Policy: anggota hanya SELECT/INSERT/UPDATE/DELETE data ruang bersamanya
- Tolak akses anon ke data bisnis
- Operasi atomik yang rawan (buat ruang bersama + jadi pemilik) taruh di fungsi database SECURITY DEFINER yang dibungkus aman, lalu GRANT hanya ke authenticated
- Jangan menaruh service role di client

Setelah migrasi:
- Terapkan ke database lokal
- Generate TypeScript types ke src/lib/database.types.ts
- Tulis ringkas daftar tabel dan policy untuk pemula

Jangan bangun halaman fitur dulu.
Jangan commit secret.
```

**Selesai jika:** `db:reset` sukses, types ter-generate, setiap tabel bisnis punya RLS.

**Jika gagal karena Docker:** minta agent menuliskan langkah perbaikan, jangan melewati RLS.

---

## Langkah 7 — Klien Supabase + proteksi rute

**Prompt:**

```text
Sambungkan Next.js ke Supabase Auth dengan pola SSR resmi untuk versi paket yang terpasang.

Buat:
- klien server (cookie session)
- proxy/middleware versi Next.js yang terpasang (cek node_modules/next/dist/docs/; di Next.js 16 bisa bernama proxy.ts, bukan middleware.ts)
- helper session: get user, require login, require keanggotaan ruang bersama
- .env.example: NEXT_PUBLIC_SUPABASE_URL, kunci publishable, NEXT_PUBLIC_SITE_URL
- JANGAN taruh service role di NEXT_PUBLIC_

Perilaku rute:
- Belum login → /masuk
- Sudah login tanpa ruang bersama → /onboarding
- Sudah login dan sudah anggota → aplikasi
- Halaman auth tidak boleh diakses jika sudah login (arahkan sesuai status onboarding)

Belum perlu UI form yang cantik, tapi proteksi harus bekerja.
Verifikasi: buka / saat logout harus ke /masuk.
Jelaskan untuk pemula alur cookie session.
```

**Selesai jika:** rute terlindungi, secret tidak bocor ke client.

---

## Langkah 8 — Daftar, masuk, keluar

**Prompt:**

```text
Implementasikan auth MVP sesuai PRD. Ikuti dokumentasi Supabase Auth + @supabase/ssr versi terpasang.

Halaman:
- /daftar
- /masuk
- keluar dari dalam aplikasi

Ketentuan:
- Email + kata sandi
- Validasi Zod di server, pesan error Bahasa Indonesia
- Server Actions, bukan route handler kecuali callback auth memang perlu
- Sesi tetap di HP sampai pengguna keluar
- Setelah daftar/masuk: jika belum punya ruang bersama ke /onboarding, jika sudah ke beranda
- Jika konfirmasi email aktif, tampilkan pesan cek email
- UI mobile-first, tombol min 44px, Bahasa Indonesia

Jangan tambah login Google/magic link kecuali PRD meminta.

Verifikasi di browser:
1. Daftar akun baru
2. Keluar
3. Masuk lagi
4. Buka / tanpa login harus ditolak

Jelaskan untuk pemula.
```

**Selesai jika:** daftar–keluar–masuk berhasil di localhost.

**Opsional setelah MVP auth stabil** (Homey menambahkannya belakangan):

```text
Tambahkan lupa kata sandi dan atur ulang kata sandi sesuai PRD jika saya minta.
Alur: /lupa-password → email tautan → /auth/callback → /atur-ulang-password.
Jaga agar halaman atur ulang hanya bisa dipakai dari sesi pemulihan.
Semua teks Bahasa Indonesia. Verifikasi dengan email lokal (Mailpit) jika memakai Supabase lokal.
```

---

## Langkah 9 — Onboarding ruang bersama + undangan

**Prompt:**

```text
Implementasikan onboarding sesuai PRD.

Harus ada:
- Pengguna tanpa ruang bersama melihat halaman onboarding
- Buat ruang bersama (nama)
- Pemilik bisa membuat kode undangan
- Penerima memasukkan kode dan bergabung
- Satu akun hanya satu ruang bersama
- Setelah berhasil, masuk ke beranda
- Tampilkan nama ruang bersama di header aplikasi
- Di halaman Lainnya: pemilik melihat/membuat kode undangan; anggota melihat petunjuk meminta kode ke pemilik
- Keluar akun

Aturan:
- Buat ruang bersama secara atomik (ruang + keanggotaan pemilik) lewat fungsi database yang sudah disiapkan
- Terima undangan juga atomik, cek kedaluwarsa dan kapasitas anggota
- RLS tetap menjadi batas keamanan
- Semua teks Bahasa Indonesia

Verifikasi dengan DUA akun browser/profil berbeda:
1. Akun A daftar, buat ruang "Uji A"
2. Akun A buat kode
3. Akun B daftar, gabung dengan kode
4. Keduanya melihat nama ruang yang sama
5. Akun B tidak bisa membuat ruang kedua

Jelaskan untuk pemula.
```

**Selesai jika:** dua akun berbagi satu ruang, akun ketiga tidak melihat data mereka.

---

## Langkah 10 — Navigasi aplikasi yang sudah login

**Prompt:**

```text
Rapikan kerangka aplikasi setelah login, sesuai brief navigasi.

Homey memakai:
- Bottom nav: Beranda, Transaksi, tombol + di tengah, Reminder, Lainnya
- Tombol + membuka pencatat transaksi dari halaman mana pun
- Halaman sekunder (tagihan, belanja, kategori, dll.) masuk menu Lainnya
- Header: nama aplikasi + nama ruang bersama

Untuk proyek baru, pakai daftar nav di docs/BRIEF.md.

Ketentuan:
- Layout grup (app) untuk halaman yang butuh keanggotaan
- FAB/tombol utama minimal 56px, kontras jelas
- Item nav aktif terlihat
- Jangan fetch di useEffect

Verifikasi 375px: jempol bisa menjangkau nav, konten tidak tertutup.
Belum wajib mengisi data fitur.
```

**Selesai jika:** berpindah tab tidak merusak layout.

---

## Langkah 11 — Kategori (atau label domain Anda)

**Prompt:**

```text
Implementasikan fitur kategori sesuai PRD.

Harus ada:
- Kategori terpisah per jenis catatan utama (contoh: pemasukan vs pengeluaran)
- Saat ruang bersama dibuat, isi kategori bawaan yang masuk akal
- Tambah, ubah nama, nonaktifkan
- Catatan wajib memilih kategori aktif yang jenisnya cocok
- Jangan hapus keras jika sudah dipakai transaksi; nonaktifkan saja

Teknis:
- Migrasi baru, jangan edit migrasi lama yang sudah diterapkan
- RLS
- Zod + Server Actions
- UI daftar + sheet/drawer tambah/ubah
- Halaman di menu Lainnya
- db:types setelah migrasi

Verifikasi: kategori bawaan muncul; tambah; ubah nama; nonaktifkan; kategori nonaktif tidak ditawarkan saat mencatat.

Jelaskan untuk pemula.
```

**Selesai jika:** kategori bisa dikelola dan terikat ke ruang bersama.

---

## Langkah 12 — Catatan utama (pemasukan & pengeluaran)

Ini jantung aplikasi. Kerjakan sampai benar-benar nyaman di HP.

**Prompt:**

```text
Implementasikan pencatatan utama sesuai PRD (di Homey: pemasukan dan pengeluaran).

Harus ada:
- Catat: jumlah integer, tanggal default hari ini (zona waktu bisnis), kategori, catatan opsional
- Ubah dan hapus, dengan konfirmasi hapus
- Daftar terbaru di atas
- Filter sederhana lewat URL search params (bulan, jenis, kategori) — logika filter di Server Component, bukan useEffect
- Tombol + global membuka form catat
- Input jumlah nyaman di HP (keypad angka lebih baik daripada keyboard teks)
- Empty state Bahasa Indonesia
- Setelah simpan, daftar dan dashboard nanti harus ikut berubah (revalidate)

Teknis:
- Tabel sudah ada / lengkapi migrasi + RLS
- Cegah kategori jenis salah
- Jumlah wajib integer > 0
- created_by terisi user yang login
- Jangan percaya household_id dari client; ambil dari keanggotaan server

Verifikasi 375px:
1. Catat pemasukan
2. Catat pengeluaran
3. Ubah jumlah
4. Hapus
5. Filter bulan
6. Refresh, data tetap ada
7. Akun di ruang lain tidak melihat catatan ini

Tulis tes unit hanya jika ada helper baru.
Jelaskan untuk pemula.
```

**Selesai jika:** catat harian bisa dilakukan tanpa zoom, data terisolasi per ruang.

---

## Langkah 13 — Tagihan / item berulang

**Prompt:**

```text
Implementasikan tagihan atau item berulang sesuai PRD.

Harus ada:
- Buat: nama, jumlah, kategori, siklus sesuai PRD (Homey MVP: bulanan), tanggal/hari jatuh tempo
- Daftar bulan berjalan: belum lunas / sudah lunas
- Tandai lunas: catat pengeluaran sesuai jumlah pada tanggal bayar, secara atomik, aman jika tombol tertekan dua kali
- Ubah dan nonaktifkan; riwayat yang sudah tercatat tetap ada
- Hari jatuh tempo 31 harus aman di bulan yang lebih pendek

UI: halaman dari menu Lainnya, form sheet, tombol lunas yang jelas.

Verifikasi:
- Buat tagihan
- Tandai lunas → muncul pengeluaran terkait
- Tidak bisa lunas dua kali untuk jatuh tempo yang sama
- Nonaktifkan → tidak muncul sebagai kewajiban baru, riwayat tetap

Jelaskan untuk pemula.
```

**Selesai jika:** lunas menghasilkan catatan pengeluaran yang benar.

---

## Langkah 14 — Reminder

**Prompt:**

```text
Implementasikan reminder sesuai PRD.

MVP Homey:
- Pengingat tagihan yang akan jatuh tempo
- Daftar di aplikasi: terlambat, hari ini, besok, beberapa hari ke depan
- Dari daftar itu pengguna bisa menandai tagihan lunas
- Tidak ada push/email/WhatsApp di MVP

Jika brief meminta reminder kustom (Homey menambahkannya kemudian):
- Judul, waktu, pengulangan
- Tandai selesai
- Zona waktu Asia/Jakarta untuk "hari ini"

Kelompokkan daftar agar mudah dipindai di HP.
Verifikasi dengan data uji: satu terlambat, satu hari ini, satu besok.
Jelaskan untuk pemula.
```

**Selesai jika:** membuka Reminder langsung menjawab “apa yang jatuh tempo?”.

---

## Langkah 15 — Daftar bersama (belanja / checklist)

**Prompt:**

```text
Implementasikan daftar bersama sesuai PRD (Homey: satu daftar belanja aktif per rumah tangga).

Harus ada:
- Tambah item: nama, jumlah opsional, catatan opsional
- Centang sudah selesai / sudah dibeli
- Hapus item
- Bersihkan item yang sudah selesai, dengan konfirmasi
- Empty state
- Perubahan terlihat anggota lain setelah muat ulang; realtime bukan syarat MVP

Verifikasi dua akun di ruang yang sama: A menambah, B melihat setelah refresh, B mencentang, A melihat.
Akun ruang lain tidak melihat daftar ini.

Jelaskan untuk pemula.
```

**Selesai jika:** checklist bersama bekerja dan terisolasi.

---

## Langkah 16 — Dashboard periode

**Prompt:**

```text
Implementasikan dashboard sesuai PRD. Ini halaman Beranda.

Homey MVP:
- Pilih bulan, default bulan berjalan zona Asia/Jakarta
- Total pemasukan, total pengeluaran, selisih
- Pengeluaran per kategori
- Tagihan bulan itu yang belum lunas
- Akses cepat ke catat transaksi dan daftar belanja

Hitung di server (query atau RPC). Jangan kirim seluruh tabel ke client untuk dijumlahkan di browser.
Pakai helper format uang dan tanggal yang sudah ada.
Tampilkan empty state jika belum ada data, plus ajakan mencatat.

Verifikasi:
- Setelah menambah transaksi, angka dashboard berubah
- Ganti bulan, angka ikut bulan itu
- 375px: angka utama terbaca tanpa zoom

Jelaskan untuk pemula rumus yang dipakai.
```

**Selesai jika:** beranda menjawab pertanyaan utama produk dalam satu layar.

---

## Langkah 17 — Export CSV

**Prompt:**

```text
Implementasikan export CSV sesuai PRD.

Harus ada:
- Unduh data catatan ruang bersama untuk periode yang dipilih
- Kolom minimal sesuai PRD (Homey: tanggal, jenis, kategori, jumlah, catatan, dicatat oleh)
- Encoding dan pemisah yang aman dibuka di spreadsheet (Homey: UTF-8 BOM, pemisah ;)
- Cegah CSV injection (nilai yang diawali = + - @)
- Hanya anggota ruang bersama yang bisa mengunduh
- Route handler boleh dipakai untuk unduhan file

Verifikasi: unduh, buka file, kolom dan jumlah cocok dengan daftar transaksi.
Jelaskan untuk pemula.
```

**Selesai jika:** file terbuka rapi dan tidak membocorkan data ruang lain.

---

## Langkah 18 — Audit MVP dan perbaikan

**Prompt:**

```text
Jangan menambah fitur baru.

Audit aplikasi terhadap docs/PRD.md bagian "Kriteria selesai MVP".

Kerjakan:
1. Jalankan npm test, lint, dan typecheck. Perbaiki yang gagal.
2. Uji alur di browser lebar 375px dari daftar sampai export.
3. Uji isolasi: dua ruang bersama berbeda.
4. Cek semua teks UI Bahasa Indonesia, termasuk error dan empty state.
5. Cek RLS: tidak ada tabel bisnis tanpa policy.
6. Cek tidak ada secret di client bundle / variabel NEXT_PUBLIC_ yang salah.
7. Perbaiki bug yang ketemu.
8. Perbarui README agar orang baru bisa menjalankan proyek dari nol.

Balas dengan tabel: kriteria PRD | lulus/gagal | bukti singkat.
Jika ada yang gagal, perbaiki sebelum bilang selesai.
```

**Selesai jika:** semua kriteria MVP lulus. Di titik ini proyek sudah “mirip Homey versi pertama”.

---

# Bagian C — Membuat hasil semakin mirip Homey (setelah MVP)

Kerjakan **hanya jika MVP sudah lulus**. Homey tumbuh lewat urutan ini, bukan sekaligus.

Setiap langkah C tetap: migrasi baru, RLS, Zod, Server Actions, tes helper, verifikasi 375px, penjelasan pemula.

---

## Langkah 19 — Review UX, baru poles

**Prompt:**

```text
Jangan menambah fitur.

Review aplikasi sebagai desainer UI/UX yang peduli alur HP:
- Apakah pengguna baru tahu harus ke mana setelah login?
- Apakah catat transaksi bisa selesai dalam beberapa ketukan?
- Apakah back dari halaman dalam kembali ke tempat yang masuk akal?
- Apakah empty state mengajari langkah berikutnya?
- Apakah ada teks yang membingungkan?
- Apakah kontras, jarak, dan ukuran sentuh cukup di 375px?

Balas dengan daftar temuan terurut dampak. Jangan coding dulu.
```

Lalu:

```text
Implementasikan temuan review UX yang tidak menambah fitur produk. Pertahankan Bahasa Indonesia dan mobile-first. Verifikasi alur utama lagi di 375px.
```

---

## Langkah 20 — Kelompok kategori (fondasi perencanaan)

Homey menambah ini agar “belanja harian” tidak tercampur “pindah ke tabungan”.

**Prompt:**

```text
MVP sudah lulus. Tambah kelompok kategori (bucket) tanpa merusak pencatatan harian.

Kelompok Homey:
- Pemasukan
- Kebutuhan
- Keinginan
- Cicilan
- Tabungan
- Lainnya

Harus ada:
- Setiap kategori pengeluaran punya kelompok
- Kategori bawaan dipetakan
- Halaman kategori bisa mengubah kelompok
- Dashboard memisahkan belanja konsumsi, tabungan, dan cicilan
- CSV menambah kolom kelompok
- Migrasi + backfill data lama
- Tes unit jika ada helper baru

Jangan membuat halaman checkup dulu.
Verifikasi dashboard setelah mencatat belanja, tabungan, dan cicilan.
```

---

## Langkah 21 — Checkup rasio

**Prompt:**

```text
Tambah halaman Checkup sesuai rasio berikut. Simpan rumus di helper murni + tes. Jangan pakai float untuk uang; rasio boleh memakai basis poin integer.

Metrik Homey:
1. Arus kas = pemasukan − pengeluaran, harus positif
2. Cicilan / pemasukan, target di bawah 30%
3. Tabungan / pemasukan, target 10–20%
4. Kebutuhan / pemasukan, target di bawah 60%
5. Dana darurat: tampilkan "Belum tersedia" jika saldonya belum diisi
6. Solvabilitas: tampilkan "Belum tersedia" jika aset belum diisi

Status: Lulus / Peringatan / Perlu perhatian / Belum tersedia
Ada pemilih bulan, penjelasan rumus singkat, tautan ke halaman pengaturan terkait.
Tautan dari Beranda.
Verifikasi dengan angka yang saya bisa hitung manual.
```

---

## Langkah 22 — Amplop anggaran

**Prompt:**

```text
Tambah Amplop anggaran.

Aturan Homey:
- Membagi PEMASUKAN bulan ini, bukan saldo kas berjalan
- Tiga amplop: Kebutuhan, Keinginan, Masa depan
- Default 50/20/30, simpan persen sebagai basis poin total 10000
- Alokasi = floor(pemasukan * bps / 10000), tampilkan sisa pembulatan jika ada
- Terpakai: kebutuhan dari bucket living, keinginan dari wants, masa depan dari saving
- Cicilan dan lainnya ditampilkan terpisah sebagai di luar amplop
- Preset 50/20/30, 50/30/20, 40/20/40
- Jika belum ada pemasukan, jelaskan bahwa jatah muncul setelah ada pemasukan

Helper + tes. RLS. UI 375px. Tautan dari Beranda dan Lainnya.
```

---

## Langkah 23 — Dana darurat dan utang berjalan

**Prompt:**

```text
Tambah dua halaman stok, terpisah dari arus kas bulan ini:

1) Dana darurat
- Saldo cadangan integer
- Target 3/6/9/12 bulan, default 6
- Cakupan dihitung dari pengeluaran bulan ini dikurangi tabungan
- Panduan: transfer ke cadangan dicatat sebagai transaksi Tabungan, lalu saldo di halaman ini diperbarui manual

2) Utang berjalan
- Nama, sisa utang, cicilan bulanan opsional, tenor pendek/panjang
- Total sisa utang
- Membayar tagihan TIDAK otomatis mengurangi sisa; pengguna memperbarui manual
- Bedakan dari tagihan rutin seperti listrik

Migrasi, RLS, Zod, empty state, tes helper.
Beranda menampilkan kartu ringkas dana darurat dan sisa utang.
Checkup mulai memakai angka ini jika sudah diisi.
```

---

## Langkah 24 — Kekayaan bersih

**Prompt:**

```text
Tambah Kekayaan bersih = aset − utang.

- Akun aset: kas, investasi, aset tetap; nilai diisi manual
- Dana darurat dihitung sebagai kas
- Utang diambil dari utang berjalan aktif, dipisah pendek/panjang
- Opsi sertakan/tidak aset tetap
- Snapshot bulanan manual, unik per ruang + bulan, simpan angka jadi
- Riwayat snapshot menampilkan pertumbuhan dibanding snapshot sebelumnya

Jangan sinkron bank. Jangan harga pasar otomatis.
Helper + tes. Verifikasi hitungan manual.
```

---

## Langkah 25 — Proyeksi tahunan

**Prompt:**

```text
Tambah Proyeksi tahunan.

Aturan Homey:
- Sisa bulan = pemasukan − pengeluaran
- Bonus = pemasukan pada kategori bernama Bonus
- Bulan yang sudah berjalan memakai angka aktual
- Bulan depan memakai sisa biasa bulan terakhir yang selesai, tanpa bonus
- Tampilkan sisa sampai Desember, sisa aktual, proyeksi sisa bulan, bonus tercatat
- Pemilih tahun

RPC/query tahunan di server. Helper + tes untuk aktual vs proyeksi.
Kartu ringkas di Beranda.
```

---

## Langkah 26 — PWA, push, cron harian (paling akhir)

**Prompt:**

```text
Tambah kemampuan aplikasi terpasang dan pengingat pagi, tanpa mengubah aturan MVP yang sudah jalan.

Harus ada:
- Web app manifest, ikon, halaman offline sederhana
- Service worker konservatif: fallback offline, jangan cache data pribadi secara agresif
- Izin notifikasi dari halaman Lainnya
- Simpan langganan push per user, RLS ketat
- Kunci VAPID: publik boleh NEXT_PUBLIC_, privat hanya server
- Cron harian terlindungi CRON_SECRET
- Digest pagi: tagihan jatuh tempo/terlambat + reminder hari ini, zona Asia/Jakarta
- Jika tidak ada item, jangan kirim notifikasi kosong
- Hapus endpoint push yang sudah 404/410
- Service role HANYA di server untuk cron
- README: cara generate VAPID, env, cara uji cron lokal

Jangan menambah jenis notifikasi lain.
Verifikasi: manifest terbaca, halaman offline ada, cron menolak tanpa secret.
```

---

## Langkah 27 — Rapikan menu Lainnya seperti Homey

**Prompt:**

```text
Rapikan halaman Lainnya menjadi kelompok yang mudah dipindai:

Harian: Tagihan rutin, Daftar belanja
Rencana: Checkup, Amplop anggaran, Proyeksi tahunan
Kekayaan: Dana darurat, Utang berjalan, Kekayaan bersih
Pengaturan: Kategori

Lalu: unduh CSV, pengaturan notifikasi, undang pasangan (khusus pemilik), keluar.

Setiap baris minimal 44px. Verifikasi 375px.
```

---

## Langkah 28 — Siap dipakai orang lain (deploy)

**Prompt:**

```text
Siapkan proyek agar bisa di-deploy, tanpa mengubah fitur.

1. Pastikan build produksi lulus.
2. README: env hosted, migrasi remote, types remote.
3. Pastikan URL situs untuk callback auth memakai env, fallback URL deploy, lalu localhost.
4. Jangan commit .env.local.
5. Buat checklist deploy yang saya bisa centang.
6. Jika saya sudah memberi akses, bantu konfigurasi. Jika belum, berhenti di checklist dan jangan mengarang kredensial.

Setelah deploy, uji: daftar, onboarding, catat satu transaksi, buka dashboard.
```

**Catatan Anda:** pasang Vercel CLI jika diminta (`npm i -g vercel`). Agent akan lebih mudah menarik env dan melihat log.

---

# Bagian D — Prompt cadangan (pakai kapan saja)

### Lanjutkan pekerjaan yang terputus

```text
Lanjutkan implementasi sampai kriteria selesai prompt terakhir terpenuhi.
Jangan menambah fitur baru.
Jangan mengulang pekerjaan yang sudah benar.
Mulai dengan menyebutkan apa yang sudah selesai dan apa yang tersisa.
```

### Hasil menyimpang dari PRD

```text
Bandingkan implementasi saat ini dengan docs/PRD.md.
Daftar penyimpangan. Perbaiki agar sesuai PRD.
Jangan menambah fitur yang tidak ada di PRD.
```

### Bug

```text
Ada bug: [jelaskan yang Anda lihat, langkah reproduksi, yang diharapkan].
Cari penyebab di kode dan data, perbaiki, lalu verifikasi ulang alur yang sama di browser 375px.
Jangan refactor besar kecuali perlu untuk perbaikan.
Jelaskan penyebabnya untuk pemula.
```

### Agent menambah fitur sendiri

```text
Batalkan atau hapus fitur yang tidak ada di docs/PRD.md dan tidak saya minta.
Kembalikan ruang lingkup ke PRD.
```

### Minta penjelasan

```text
Jelaskan perubahan terakhir untuk developer pemula: file mana yang berubah, alur datanya, dan kenapa memakai Server Action serta RLS.
Jangan mengubah kode.
```

### Ganti domain tanpa ganti arsitektur

```text
Pertahankan arsitektur saat ini (App Router, Server Actions, Zod, Supabase RLS, shell HP).
Ganti domain produk mengikuti docs/BRIEF.md yang baru.
Daftar pemetaan: entitas lama → entitas baru, halaman lama → halaman baru, yang harus dihapus.
Jangan coding dulu. Tunggu saya setujui pemetaan itu.
```

---

# Bagian E — Urutan ringkas

Centang setelah kriteria langkah itu lulus.

**Fondasi**

- [ ] 0 Brief
- [ ] 1 PRD
- [ ] 2 Aturan proyek
- [ ] 3 Scaffold
- [ ] 4 Shell UI
- [ ] 5 Helper + tes
- [ ] 6 Database + RLS
- [ ] 7 Session + proteksi rute
- [ ] 8 Auth
- [ ] 9 Onboarding + undangan
- [ ] 10 Navigasi

**MVP**

- [ ] 11 Kategori
- [ ] 12 Catatan utama
- [ ] 13 Tagihan berulang
- [ ] 14 Reminder
- [ ] 15 Daftar bersama
- [ ] 16 Dashboard
- [ ] 17 CSV
- [ ] 18 Audit MVP

**Mirip Homey lengkap (opsional)**

- [ ] 19 Review UX
- [ ] 20 Kelompok kategori
- [ ] 21 Checkup
- [ ] 22 Amplop
- [ ] 23 Dana darurat + utang
- [ ] 24 Kekayaan bersih
- [ ] 25 Proyeksi tahunan
- [ ] 26 PWA + push + cron
- [ ] 27 Menu Lainnya
- [ ] 28 Deploy

---

# Bagian F — Apa yang membuat Homey “jadi Homey”

Pakai daftar ini saat menilai proyek baru. Jika poin arsitektur terpenuhi, hasilnya akan terasa satu keluarga dengan Homey meskipun domainnya diganti.

1. Satu brief, satu PRD, aturan agent dikunci sebelum kode fitur.
2. HP dulu: kolom sempit, bottom nav, tombol jempol, teks Indonesia.
3. Satu ruang bersama, undangan, isolasi data.
4. Catat cepat: tombol + selalu ada.
5. Angka dan tanggal punya aturan tetap, dites.
6. Server yang membaca dan menulis data. Browser hanya untuk interaksi.
7. Database menolak akses silang, bukan hanya UI yang menyembunyikan.
8. Fitur perencanaan ditambah belakangan, setelah pencatatan harian beres.
9. Setiap langkah diverifikasi di layar 375px, bukan hanya “kode sudah ditulis”.

Jika Anda hanya mengubah Bagian A, lalu menjalankan Langkah 0 sampai 18, Anda mendapat aplikasi baru dengan cara kerja yang sama seperti Homey versi MVP.
