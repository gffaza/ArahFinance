# Brief proyek: Arah

Dokumen ini merapikan kesepakatan produk. Maksud brief tidak diubah.

## Identitas

- **Nama aplikasi:** Arah
- **Tagline:** Keputusan investasi berdasarkan data, portofolio, dan catatan alasan
- **Jenis produk:** aplikasi web mobile-first
- **Bahasa UI:** Bahasa Indonesia
- **Zona waktu bisnis:** Asia/Jakarta
- **Mata uang:** Rupiah, disimpan integer, tampil Rp15.000
- **Basis teknis:** `homey-main` dipakai sebagai referensi arsitektur (Next.js App Router, Supabase, RLS, shell HP). Folder `homey-main` tetap utuh. Arah dikerjakan sebagai salinan yang diubah. Domain rumah tangga Homey diganti. Styling UI/UX boleh diubah agar relevan untuk keputusan investasi.

## Masalah

Saya membeli dan menjual aset karena ikut-ikutan dan asumsi pribadi, tanpa analisis yang jelas. Saya butuh alat pribadi yang merangkum kondisi ekonomi Indonesia, menganalisis aset di portofolio saya, lalu membantu memutuskan tahan, tambah, kurangi, atau jual, dengan alasan tertulis.

## Pengguna utama

Saya sendiri. HP adalah perangkat utama, desain mulai lebar 375px.

## Ruang bersama

Ruang pribadi. Satu akun = satu portofolio. Tidak ada undangan pasangan atau anggota di MVP.

## Kelas aset

Beberapa kelas aset wajib ada sejak awal:

- Saham
- Reksa dana
- Pasar uang
- Obligasi

Daftar aset tidak di-hardcode. Posisi bisa ditambah, diubah, dan dihapus di dalam aplikasi.

## Ritme keputusan

- **Briefing 2x sehari** (pagi dan setelah penutupan, zona Asia/Jakarta) untuk pemantauan: apa yang berubah. Default briefing adalah tidak bertindak.
- **Keputusan tercatat** pada review mingguan, atau saat tesis batal karena peristiwa besar.
- Review alokasi dilakukan secara bulanan.

Briefing 2x sehari bukan perintah trading.

## Sumber data

Utamakan sumber yang relevan dan kredibel:

- Bank Indonesia
- BPS
- IDX
- PHEI
- NAB reksa dana dari manajer investasi atau bank kustodian

Data global hanya sebagai konteks jika memengaruhi Indonesia. Setiap data pasar menampilkan sumber dan waktu update.

## Alur inti

1. Daftar / masuk
2. Isi atau ubah portofolio (saham, reksa dana, pasar uang, obligasi) kapan saja
3. Baca briefing pagi atau sore
4. Buka analisis satu posisi
5. Catat keputusan mingguan atau saat tesis batal
6. Lihat dashboard alokasi
7. Ekspor rangkuman insight untuk dibagikan
8. Unduh CSV

## Fitur MVP

Wajib, jangan ditambah tanpa diminta:

- Login email + kata sandi, daftar, keluar
- Onboarding ruang pribadi + nama portofolio
- Catat, ubah, hapus posisi dari beberapa kelas aset; daftar aset bisa diubah di dalam aplikasi
- Watchlist aset yang dipantau
- Briefing 2x sehari untuk pemantauan, bukan perintah trading
- Review keputusan mingguan + keputusan saat peristiwa besar
- Analisis per posisi: data pasar, konteks ekonomi Indonesia, risiko, usulan aksi, batas batal tesis
- Jurnal keputusan: tahan, beli, jual, tambah, kurangi, plus alasan
- Dashboard: nilai portofolio, alokasi per kelas aset, perubahan sejak briefing sebelumnya
- Rangkuman insight portofolio yang bisa diekspor/dibagikan
- Kartu bagikan MVP menyembunyikan nominal secara default; pengguna boleh memilih menampilkan nominal
- Kartu bagikan berisi proses dan kondisi portofolio, plus disclaimer bahwa itu catatan pribadi dan bukan rekomendasi investasi
- Export CSV portofolio dan jurnal keputusan
- Setiap data pasar menampilkan sumber dan waktu update

## Di luar MVP

Jangan dikerjakan sebelum diminta:

- Input penghasilan dan pengeluaran bulanan
- Rekomendasi strategi otomatis berdasarkan cashflow
- Orang lain bergabung ke portofolio yang sama
- Notifikasi push, login sosial, integrasi broker, trading bot, order otomatis
- OCR, multi mata uang, aplikasi native
- Analisis seluruh emiten BEI di luar portofolio dan watchlist
- Fitur rumah tangga Homey: tagihan, belanja, undangan pasangan, amplop, checkup, utang rumah tangga

## Stack

Next.js App Router, TypeScript strict, Tailwind CSS, shadcn/ui, Supabase (Auth + Postgres + RLS), Zod

## Navigasi HP

Bottom nav — Beranda, Portofolio, tombol + di tengah untuk catat keputusan, Pasar, Lainnya

## Kriteria selesai MVP

Saya bisa login, menambah/mengubah aset sendiri, membaca briefing pagi/sore, melihat analisis satu posisi, mencatat keputusan beserta alasan pada ritme mingguan atau saat tesis batal, melihat alokasi di dashboard, mengekspor rangkuman insight untuk dibagikan dengan nominal tersembunyi secara default, dan mengunduh CSV. Data akun A tidak terlihat oleh akun B. Semua alur selesai di lebar 375px dengan teks Bahasa Indonesia. Aplikasi tidak mengeksekusi transaksi ke broker.
