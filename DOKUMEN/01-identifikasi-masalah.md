# Identifikasi Masalah — Smart Medika

Aplikasi gabungan farmasi, medis, dan akuntansi untuk membantu mengelola data obat, resep, transaksi penjualan, pengaduan, dan laporan keuangan dalam satu sistem terpadu.

## 1. Latar Belakang

Beberapa tugas di lingkungan universitas sebelumnya diselesaikan dengan aplikasi tersendiri (misal Medstock untuk manajemen stok obat dan tanggal kedaluwarsa). Padahal kebutuhan tersebut beririsan dan sering kali dilakukan manual, sehingga data tersebar di file, catatan, atau aplikasi berbeda, sulit dirapikan, dan tidak bisa dicari secara cepat.

Di sisi lain, data transaksi, data obat, data resep, dan data pengaduan belum memiliki satu alur kerja bersama. Tenaga kerja (super admin, admin, kasir, gudang) masing-masing memegang tanggung jawab terpisah, sehingga proses kerja bisa ketinggalan dan sulit dievaluasi.

## 2. Rumusan Masalah

- Tidak ada sistem terpusat untuk mengelola data obat: kode, nama, kategori, harga beli/jual, stok, dan tanggal kedaluwarsa.
- Stok obat yang sudah di bawah batas minimum (≤ 10 satuan) dan obat yang mendekati kedaluwarsa (≤ 60 hari sebelum ED) sulit segera terdeteksi.
- Transaksi penjualan kasir apotek tidak otomatis memperbarui stok dan tidak tersimpan sebagai riwayat transaksi.
- Reksa (daftar resepsi/preskripsi simulasi) tidak terverifikasi status (menunggu, disiapkan, diserahkan).
- Pengaduan pelayanan tidak dilacak statusnya (baru masuk, ditangani, selesai).
- Laporan penjualan dan persediaan tidak bisa dirapikan dengan cepat untuk keputusan.
- Informasi statistik (jumlah obat, stok minimum, obat ragu ED, transaksi, kebutuhan pengadaan) tidak tersedia dalam satu dashboard.
- Data tidak teraudit: perubahan master data, transaksi, login, logout sulit dilacak.

## 3. Tujuan Aplikasi

Smart Medika adalah aplikasi web yang membantu:

- Mengelola data obat, resep, transaksi kasir, pengaduan, pengguna, dan log aktivitas.
- Mengurangi stok otomatis saat transaksi dilakukan, serta memberi notifikasi stok minimum dan obat mendekati/lewat tanggal kedaluwarsa.
- Menyediakan dashboard statistik dan laporan penjualan/persediaan.
- Menyediakan akses berdasarkan peran: Super Admin, Admin, Kasir, Gudang.

## 4. Batasan & Prinsip

- Seluruh data adalah **simulasi/dummy**, bukan data nyata pasien, resep, atau keuangan.
- Aplikasi **tidak boleh** menetapkan diagnosis, menentukan terapi, atau menggantikan keputusan klinis.
- Fitur terkait rekam medis (jika ada) adalah simulasi dan tetap memerlukan verifikasi manusia.

## 5. Hasil yang diharapkan (pada tahap ini)

1. Pengguna: super admin, admin, kasir, gudang.
2. Kebutuhan fungsional: manajemen obat, resep, pengaduan, kasir, laporan, dashboard, manajemen user/role, notifikasi stok/ED.
3. Alur sistem: login → masuk sesuai peran → gunakan modul → transaksi otomatis update stok → pantau dashboard & notifikasi.
