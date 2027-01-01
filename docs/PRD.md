# PRD: Arah

Aplikasi web mobile-first untuk membantu satu orang mengambil keputusan investasi berdasarkan data, portofolio sendiri, dan catatan alasan.

**Status:** Draft MVP  
**Bahasa UI:** Bahasa Indonesia  
**Pengguna utama:** pemilik portofolio pribadi (satu orang)

---

## 1. Masalah

Pemilik portofolio sering membeli atau menjual aset karena ikut-ikutan dan asumsi pribadi, tanpa analisis yang jelas. Catatan posisi tersebar, alasan keputusan tidak tertulis, dan kondisi ekonomi Indonesia jarang dicek sebelum bertindak. Akibatnya sulit membedakan kapan harus menahan, menambah, mengurangi, atau menjual.

Arah menyatukan portofolio pribadi, briefing pasar, analisis per posisi, dan jurnal keputusan dalam satu aplikasi yang nyaman dipakai di HP.

## 2. Tujuan produk

- Pemilik bisa mencatat dan mengubah posisi saham, reksa dana, pasar uang, dan obligasi tanpa spreadsheet.
- Briefing 2x sehari menjawab “apa yang berubah?” tanpa mendorong trading setiap saat.
- Setiap posisi punya analisis: data, konteks ekonomi Indonesia, risiko, usulan aksi, dan batas batal tesis.
- Keputusan dicatat beserta alasan pada review mingguan atau saat tesis batal.
- Dashboard menunjukkan nilai portofolio, alokasi per kelas aset, dan perubahan sejak briefing sebelumnya.
- Rangkuman insight bisa diekspor untuk dibagikan, dengan nominal tersembunyi secara default.
- Portofolio dan jurnal keputusan bisa diunduh sebagai CSV.

## 3. Pengguna dan konteks pakai

- **Pemilik portofolio:** satu-satunya pengguna MVP. Membuat ruang pribadi, mengisi posisi, membaca briefing, mencatat keputusan, mengekspor rangkuman.
- **Perangkat:** HP sebagai perangkat utama (lebar desain mulai 375px). Desktop adalah tambahan.
- **Konteks:** pagi sebelum aktivitas, sore setelah pasar tutup, review mingguan, atau saat ada peristiwa yang membatalkan tesis.
- **Bukan pengguna MVP:** pasangan, anggota lain, atau publik yang menerima kartu bagikan. Penerima kartu hanya melihat rangkuman yang diekspor, tanpa masuk ke data akun.

## 4. Ruang lingkup MVP

### 4.1 Login

Pengguna dapat daftar, masuk, dan keluar dari akun.

**Harus ada**

- Daftar dengan email dan kata sandi.
- Masuk dengan email dan kata sandi.
- Keluar dari dalam aplikasi.
- Pesan error dalam Bahasa Indonesia jika email/kata sandi kosong, format email salah, atau kredensial tidak cocok.
- Sesi tetap aktif di HP sampai pengguna keluar.
- Setelah masuk: jika belum punya ruang pribadi, pengguna diarahkan ke onboarding. Jika sudah punya, pengguna diarahkan ke Beranda.
- Jika konfirmasi email aktif, tampilkan pesan untuk memeriksa email.

**Tidak termasuk MVP:** login sosial, magic link, lupa kata sandi, dan manajemen sesi multi-perangkat.

### 4.2 Ruang pribadi dan onboarding

Satu akun terhubung ke satu portofolio pribadi.

**Harus ada**

- Pengguna tanpa ruang pribadi melihat halaman onboarding setelah masuk.
- Onboarding meminta nama portofolio (wajib, 1–60 karakter).
- Setelah disimpan, ruang pribadi dibuat dan pengguna masuk ke Beranda.
- Nama portofolio tampil di header aplikasi.
- Satu akun hanya boleh punya satu ruang pribadi. Percobaan membuat ruang kedua ditolak dengan pesan Bahasa Indonesia.
- Halaman Lainnya menampilkan nama portofolio dan tombol keluar.

**Tidak termasuk MVP:** undangan pasangan, gabung lewat kode, multi-portofolio per akun, transfer kepemilikan.

**Empty state:** sebelum onboarding selesai, pengguna tidak melihat data portofolio.

### 4.3 Portofolio posisi

Pemilik mencatat aset yang benar-benar dimiliki. Daftar aset tidak dikunci di kode; semua posisi diubah dari dalam aplikasi.

**Harus ada**

Field wajib saat menambah atau mengubah posisi:

- Kelas aset: Saham, Reksa dana, Pasar uang, atau Obligasi
- Nama aset
- Jumlah unit (saham: lembar; reksa dana: unit penyertaan; pasar uang dan obligasi: unit atau nominal sesuai instrumen)
- Nilai perolehan total dalam rupiah utuh
- Nilai terkini total dalam rupiah utuh
- Tanggal nilai terkini

Field opsional:

- Kode atau ticker (contoh: BBCA)
- Catatan
- Tesis singkat
- Batas batal tesis

Aksi:

- Tambah posisi dari halaman Portofolio
- Ubah posisi
- Hapus posisi, dengan konfirmasi
- Daftar dikelompokkan per kelas aset
- Setiap baris menampilkan nama, kelas, nilai terkini, dan perubahan nilai terhadap perolehan
- Setelah simpan, pengguna kembali ke daftar Portofolio dan posisi baru atau yang diubah terlihat
- Nilai rupiah harus bilangan bulat lebih dari 0 untuk nilai perolehan dan nilai terkini
- Jumlah unit harus lebih dari 0

**Empty state:** “Belum ada posisi. Tambah aset pertama Anda.” plus tombol tambah.

**Tidak termasuk MVP:** impor otomatis dari broker, sinkron rekening efek, harga real-time, lot pecahan rumit, multi mata uang, lampiran dokumen.

### 4.4 Watchlist

Pemilik memantau aset yang belum tentu dimiliki.

**Harus ada**

Field wajib:

- Kelas aset
- Nama aset

Field opsional:

- Kode atau ticker
- Catatan kenapa dipantau

Aksi:

- Tambah, ubah, hapus item watchlist
- Hapus memakai konfirmasi
- Item watchlist tidak mengubah nilai portofolio
- Dari item watchlist, pengguna bisa membuka analisis jika data tersedia
- Pengguna bisa memindahkan item watchlist menjadi posisi portofolio dengan mengisi field posisi yang wajib

**Empty state:** “Watchlist masih kosong. Tambah aset yang ingin dipantau.”

**Tidak termasuk MVP:** watchlist seluruh emiten BEI, screener pasar, peringkat otomatis semua saham.

### 4.5 Briefing 2x sehari

Briefing adalah pemantauan, bukan perintah trading.

**Harus ada**

- Dua slot briefing per hari kerja, zona Asia/Jakarta:
  - Pagi: tersedia mulai 07.00
  - Sore: tersedia mulai 16.30
- Beranda menampilkan briefing terbaru yang sudah tersedia
- Isi briefing:
  - Tanggal dan slot (pagi/sore)
  - Ringkasan kondisi ekonomi Indonesia yang relevan hari itu
  - Konteks global hanya jika memengaruhi Indonesia
  - Daftar posisi yang perlu diperhatikan
  - Kalimat default: “Tidak ada tindakan wajib. Keputusan dicatat pada review mingguan atau saat tesis batal.”
  - Sumber dan waktu update setiap data pasar yang ditampilkan
- Jika belum ada posisi, briefing tetap tampil sebagai konteks pasar, plus ajakan menambah posisi
- Pengguna bisa membuka briefing pagi atau sore pada hari yang sama jika keduanya sudah tersedia
- Di akhir pekan atau hari libur bursa, briefing memakai data terakhir yang tersedia dan menandai bahwa pasar sedang tutup

**Empty state / data belum siap:** “Briefing belum tersedia. Data terakhir: [tanggal, jam, sumber].”

**Tidak termasuk MVP:** notifikasi push saat briefing terbit, perintah beli/jual otomatis, siaran langsung, chat analis.

### 4.6 Review keputusan mingguan dan keputusan saat tesis batal

Keputusan tidak dicatat otomatis dari briefing.

**Harus ada**

- Review mingguan tersedia sepanjang minggu berjalan, zona Asia/Jakarta. Minggu dimulai Senin.
- Saat review mingguan, setiap posisi aktif muncul dengan usulan aksi dari analisis terakhir: tahan, tambah, kurangi, atau jual
- Pengguna wajib memilih aksi dan menulis alasan sebelum menyimpan keputusan posisi itu
- Jika tesis sebuah posisi batal, pengguna bisa mencatat keputusan di luar jadwal mingguan dengan jenis pemicu “Tesis batal”
- Keputusan di luar tesis batal dan di luar review mingguan tidak menjadi alur utama MVP
- Review alokasi bulanan: di awal bulan, dashboard menampilkan pengingat untuk meninjau porsi kelas aset. Pengguna mencatat hasil tinjauan sebagai keputusan jenis “Tahan” atau penyesuaian posisi, plus alasan
- Setelah keputusan disimpan, entri masuk ke jurnal dan tidak mengubah posisi secara otomatis. Jika pengguna benar-benar membeli atau menjual, ia memperbarui posisi secara manual di Portofolio

**Empty state:** jika belum ada posisi, review mingguan menampilkan “Tambah posisi dulu sebelum review.”

**Tidak termasuk MVP:** eksekusi order, auto-rebalance, pengingat push untuk review.

### 4.7 Analisis per posisi

Setiap posisi aktif punya halaman analisis.

**Harus ada**

- Nama aset, kelas, nilai terkini, sumber, dan waktu update
- Data pasar yang relevan menurut kelas:
  - Saham: harga terakhir yang tersedia, perubahan, konteks indeks jika ada
  - Reksa dana: NAB terakhir, tanggal NAB, perubahan
  - Pasar uang: nilai posisi, konteks suku bunga atau imbal hasil yang relevan jika tersedia
  - Obligasi: harga atau yield terakhir yang tersedia, tenor jika dicatat
- Konteks ekonomi Indonesia yang terkait (suku bunga, inflasi, rupiah, atau yield, sesuai ketersediaan data)
- Risiko utama dalam 1–3 poin
- Usulan aksi: tahan, tambah, kurangi, atau jual
- Batas batal tesis: diambil dari catatan posisi jika ada; jika kosong, tampilkan “Batas batal tesis belum diisi”
- Tombol untuk mencatat keputusan dari halaman ini
- Jika data pasar untuk aset itu belum ada, analisis tetap menampilkan data posisi yang diisi pengguna, plus pesan data pasar belum tersedia

**Tidak termasuk MVP:** laporan analisis penuh bergaya riset broker, target harga, skor teknikal puluhan indikator, opini tanpa sumber.

### 4.8 Jurnal keputusan

Setiap keputusan tersimpan sebagai catatan.

**Harus ada**

Field wajib:

- Tanggal keputusan (default: hari ini, zona Asia/Jakarta)
- Posisi atau aset terkait
- Aksi: Tahan, Beli, Jual, Tambah, atau Kurangi
- Pemicu: Review mingguan, Tesis batal, atau Review alokasi bulanan
- Alasan (wajib, minimal 10 karakter)

Field opsional:

- Catatan tambahan

Aksi:

- Lihat daftar jurnal, terbaru di atas
- Buka detail satu keputusan
- Keputusan yang sudah disimpan tidak diubah diam-diam; jika salah, pengguna menambah catatan koreksi baru
- Hapus keputusan memakai konfirmasi

**Empty state:** “Belum ada keputusan tercatat. Mulai dari review mingguan atau analisis posisi.”

**Tidak termasuk MVP:** jurnal publik, komentar orang lain, skor kedisiplinan otomatis.

### 4.9 Dashboard alokasi

Beranda adalah dashboard plus briefing terbaru.

**Harus ada**

- Nama portofolio
- Total nilai terkini portofolio
- Total nilai perolehan
- Selisih nilai terkini dikurangi nilai perolehan
- Alokasi per kelas aset, dalam persen
- Perubahan total nilai sejak briefing sebelumnya, jika briefing sebelumnya ada
- Status review minggu ini: belum atau sudah
- Akses cepat ke tambah posisi, buka analisis, dan catat keputusan
- Semua hitungan dilakukan dari data posisi ruang pribadi, bukan dari input bebas di layar

Rumus:

- Nilai portofolio = jumlah nilai terkini seluruh posisi aktif
- Alokasi kelas = nilai terkini kelas itu dibagi nilai portofolio
- Selisih = nilai terkini − nilai perolehan
- Perubahan sejak briefing sebelumnya = nilai portofolio sekarang − nilai portofolio pada briefing sebelumnya

**Empty state:** “Belum ada data portofolio. Tambah posisi untuk melihat alokasi.” plus tombol tambah posisi.

**Tidak termasuk MVP:** grafik multi-bulan, banding indeks, proyeksi imbal hasil, skor kesehatan keuangan rumah tangga.

### 4.10 Rangkuman insight untuk dibagikan

Pemilik bisa membuat rangkuman dari aset yang dimiliki, lalu mengekspornya untuk dibagikan.

**Harus ada**

- Tombol buat rangkuman dari Beranda atau Lainnya
- Isi rangkuman:
  - Nama aplikasi Arah
  - Tanggal pembuatan, zona Asia/Jakarta
  - Alokasi per kelas aset dalam persen
  - Jumlah posisi per kelas
  - Ringkasan status: berapa posisi ditahan, ditinjau, atau perlu perhatian menurut analisis terakhir
  - Paling banyak 3 poin konteks ekonomi Indonesia dari briefing terakhir
  - Disclaimer: “Ini catatan pribadi, bukan rekomendasi investasi.”
- Nominal rupiah disembunyikan secara default
- Ada pilihan eksplisit “Tampilkan nominal” sebelum ekspor; jika tidak dipilih, angka rupiah tidak muncul
- Nama aset individual boleh tampil; nilai rupiah per aset mengikuti pilihan nominal
- Hasil ekspor berupa file yang bisa dibagikan dari HP (teks atau gambar ringkas)
- Kartu bagikan tidak memuat email, alasan jurnal yang bersifat pribadi, atau data akun lain

**Empty state:** “Tambah posisi dulu sebelum membuat rangkuman.”

**Tidak termasuk MVP:** tautan publik permanen, orang lain bergabung lewat kartu, feed sosial, komentar, ajakan beli ticker tertentu.

### 4.11 Export CSV

**Harus ada**

- Unduh CSV portofolio
- Unduh CSV jurnal keputusan
- CSV portofolio minimal berisi: kelas aset, nama, kode, jumlah unit, nilai perolehan, nilai terkini, tanggal nilai terkini, catatan
- CSV jurnal minimal berisi: tanggal, aset, aksi, pemicu, alasan
- File memakai encoding dan pemisah yang aman dibuka di spreadsheet umum
- Hanya pemilik ruang pribadi yang bisa mengunduh datanya
- Nilai yang berpotensi dibaca sebagai rumus spreadsheet dinetralkan

**Tidak termasuk MVP:** export PDF laporan lengkap, kirim otomatis ke email.

### 4.12 Data pasar, sumber, dan waktu update

**Harus ada**

- Setiap angka pasar menampilkan sumber dan waktu update
- Sumber yang diutamakan: Bank Indonesia, BPS, IDX, PHEI, serta NAB dari manajer investasi atau bank kustodian
- Jika satu sumber gagal, aplikasi menampilkan data terakhir yang tersimpan plus status “data tertunda”
- Analisis tidak boleh menampilkan angka pasar tanpa sumber

**Tidak termasuk MVP:** data detik-detik, order book, berita berbayar, scraping sumber yang tidak kredibel sebagai fondasi utama.

### 4.13 Navigasi HP

**Harus ada**

- Bottom nav: Beranda, Portofolio, tombol + di tengah, Pasar, Lainnya
- Tombol + membuka form catat keputusan dari halaman mana pun setelah login dan onboarding
- Halaman Pasar menampilkan briefing dan watchlist
- Halaman Lainnya memuat: analisis ringkas, rangkuman bagikan, export CSV, pengaturan portofolio, keluar
- Item nav yang aktif terlihat jelas
- Header: nama aplikasi + nama portofolio

**Tidak termasuk MVP:** menu rumah tangga Homey (tagihan, belanja, reminder rumah tangga, checkup, amplop).

## 5. Di luar MVP

Sengaja ditunda agar rilis pertama tetap bisa dipakai untuk keputusan pribadi:

| Fitur | Alasan ditunda |
| --- | --- |
| Input penghasilan dan pengeluaran bulanan | Strategi berbasis cashflow butuh data belanja yang belum dicatat di MVP |
| Rekomendasi strategi otomatis berdasarkan cashflow | Bergantung pada data keuangan bulanan yang belum ada |
| Orang lain bergabung ke portofolio yang sama | MVP hanya untuk pemilik; berbagi data menambah risiko privasi |
| Tautan publik permanen dan akun orang lain | Kartu bagikan MVP cukup sebagai file ekspor |
| Notifikasi push | Briefing cukup dibuka di aplikasi |
| Login sosial | Login email sudah cukup untuk pemakaian pribadi |
| Integrasi broker dan order otomatis | Arah bukan aplikasi trading |
| Trading bot | Di luar tujuan produk |
| Lupa kata sandi | Bisa ditambah setelah auth dasar stabil |
| OCR, multi mata uang, aplikasi native | Tidak diperlukan untuk keputusan MVP di HP |
| Analisis seluruh emiten BEI di luar portofolio dan watchlist | Cakupan terlalu lebar untuk rilis pertama |
| Fitur rumah tangga Homey | Domain berbeda: tagihan, belanja, undangan pasangan, amplop, checkup, utang rumah tangga |
| Data pasar real-time berbayar | Briefing 2x sehari cukup memakai data harian atau penutupan yang kredibel |

## 6. Aturan data dan pengalaman

- Semua teks yang dilihat pengguna dalam Bahasa Indonesia, termasuk tombol, error, empty state, konfirmasi, dan disclaimer.
- Uang disimpan sebagai bilangan bulat rupiah. Tampilan memakai format Indonesia, misalnya `Rp15.000` dan `-Rp15.000`.
- Persen alokasi ditampilkan sampai 1 angka di belakang koma jika perlu, dihitung dari nilai integer.
- Tanggal, “hari ini”, slot briefing, minggu berjalan, dan bulan berjalan memakai zona waktu Asia/Jakarta, bukan zona waktu server.
- Harga unit, NAB, yield, dan kurs boleh memakai ketelitian yang sesuai instrumen, tetapi nilai portofolio dan export rupiah tetap dari nilai integer posisi.
- Setiap ruang pribadi hanya melihat datanya sendiri. Akun A tidak boleh melihat portofolio, watchlist, briefing tersimpan, jurnal, atau file ekspor akun B.
- Alur utama harus selesai di layar HP tanpa zoom.
- Tombol dan kontrol interaktif punya area sentuh minimal 44×44px. Tombol + minimal 56×56px.
- Arah tidak mengeksekusi transaksi ke broker.
- Aplikasi menampilkan disclaimer bahwa analisis adalah alat bantu keputusan pribadi, bukan rekomendasi investasi berizin.
- Styling boleh berbeda dari Homey, selama tetap mobile-first, kontras cukup, dan angka portofolio mudah dibaca di 375px.

## 7. Alur pengguna utama

1. Pengguna daftar dengan email dan kata sandi, lalu masuk.
2. Pengguna mengisi nama portofolio di onboarding.
3. Pengguna menambah posisi saham, reksa dana, pasar uang, dan/atau obligasi.
4. Pengguna menambah aset pantauan ke watchlist jika perlu.
5. Pagi atau sore, pengguna membuka Beranda dan membaca briefing terbaru.
6. Pengguna membuka analisis satu posisi.
7. Pada review mingguan, atau saat tesis batal, pengguna menekan +, memilih aksi, dan menulis alasan.
8. Jika benar-benar terjadi transaksi, pengguna memperbarui posisi di Portofolio secara manual.
9. Pengguna melihat alokasi dan perubahan nilai di dashboard.
10. Pengguna membuat rangkuman insight; nominal tersembunyi secara default; lalu mengekspor untuk dibagikan.
11. Pengguna mengunduh CSV portofolio atau jurnal jika perlu arsip.
12. Pengguna keluar dari akun.

## 8. Kriteria selesai MVP

MVP dianggap selesai jika semua poin ini bisa diuji:

- [ ] Pengguna bisa daftar, masuk, dan keluar dengan email + kata sandi.
- [ ] Pengguna tanpa ruang pribadi diarahkan ke onboarding, lalu bisa membuat satu portofolio.
- [ ] Akun yang sudah punya portofolio tidak bisa membuat portofolio kedua.
- [ ] Posisi saham, reksa dana, pasar uang, dan obligasi bisa ditambah, diubah, dan dihapus dari dalam aplikasi.
- [ ] Watchlist bisa ditambah, diubah, dan dihapus, tanpa mengubah nilai portofolio.
- [ ] Briefing pagi tersedia mulai 07.00 Asia/Jakarta dan briefing sore mulai 16.30 Asia/Jakarta pada hari data tersedia.
- [ ] Briefing menampilkan sumber dan waktu update, serta kalimat bahwa tidak ada tindakan wajib.
- [ ] Analisis satu posisi menampilkan data, konteks, risiko, usulan aksi, dan batas batal tesis.
- [ ] Keputusan mingguan atau saat tesis batal bisa disimpan hanya jika aksi dan alasan terisi.
- [ ] Menyimpan keputusan tidak mengubah posisi secara otomatis.
- [ ] Dashboard menampilkan nilai portofolio, alokasi per kelas aset, dan perubahan sejak briefing sebelumnya.
- [ ] Rangkuman insight bisa diekspor; tanpa memilih “Tampilkan nominal”, angka rupiah tidak muncul; disclaimer terlihat.
- [ ] CSV portofolio dan CSV jurnal bisa diunduh dan dibuka.
- [ ] Data akun A tidak terlihat oleh akun B, termasuk lewat unduhan CSV.
- [ ] Semua alur di atas selesai di lebar 375px dengan teks Bahasa Indonesia.
- [ ] Tidak ada alur yang mengirim order ke broker.

## 9. Non-tujuan rilis pertama

Arah MVP bukan aplikasi trading, bukan bot, bukan penasihat investasi berizin, dan bukan aplikasi keuangan rumah tangga. Fokusnya satu orang yang ingin berhenti membeli atau menjual karena ikut-ikutan, lalu mulai mencatat alasan di balik setiap keputusan.
