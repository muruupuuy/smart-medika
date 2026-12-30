# Analisis Kebutuhan — Smart Medika

## 1. Analisis Pengguna (User Roles)

Aplikasi memiliki 4 jenis pengguna (role) dengan kewenangan yang diatur:
1. **Super Admin**: Akses penuh ke seluruh fitur sistem, manajemen user, konfigurasi, audit log, dan hapus data.
2. **Admin**: Mengelola master data obat, resep, pengaduan, laporan, dan dashboard. Tidak bisa mengelola user dan konfigurasi sistem.
3. **Kasir**: Transaksi penjualan kasir (kasir apotek), melihat daftar obat, mencatat transaksi, dan mencetak struk.
4. **Gudang**: Mengelola stok masuk/keluar, memantau obat kedaluwarsa, stok minimum, dan update data obat.

## 2. Kebutuhan Fungsional (Functional Requirements)

### F-01: Autentikasi & Otorisasi
- Pengguna harus login terlebih dahulu untuk mengakses menu internal.
- Cookie session diamankan HTTP-Only.
- Redireksi otomatis berdasarkan hak akses role (Role-Based Access Control).

### F-02: Manajemen Obat (Master Data)
- Pencatatan: kode, nama, kategori, harga beli, harga jual, stok, dan tanggal kedaluwarsa (ED).
- Fungsi pencarian, filter stok rendah (≤ 10), filter kedaluwarsa (≤ 60 hari).

### F-03: Pelayanan Resep (Simulasi)
- Catat resep: nomor resep, nama dokter, nama pasien, tanggal, daftar obat, dan status (Menunggu, Disiapkan, Diserahkan).

### F-04: Transaksi Penjualan (Kasir)
- Pembuatan keranjang transaksi (pilih obat, input jumlah, hitung subtotal & total).
- Tombol simpan transaksi: otomatis mengurangi stok obat secara atomik.
- Cetak struk/nota simulasi.

### F-05: Manajemen Pengaduan Pelayanan
- Form pengaduan: tanggal, nama pengadu, detail aduan, kategori, dan status (Masuk, Ditangani, Selesai).

### F-06: Dashboard & Notifikasi
- Dashboard statistik: total obat, obat stok rendah (stok ≤ 10), obat mendekati ED (ED ≤ 60 hari), total omzet transaksi.
- Alert/Notifikasi daftar obat yang perlu penanganan segera.

### F-07: Laporan Penjualan & Persediaan
- Laporan penjualan: riwayat transaksi harian/bulanan, omzet, laba kotor.
- Laporan persediaan: nilai stok gudang saat ini.

### F-08: Manajemen User & Audit Log (Admin & Super Admin)
- Super Admin dapat membuat user, mengubah role, menonaktifkan akun, dan melihat daftar audit log (aktivitas user).

## 3. Kebutuhan Nonfungsional (Non-Functional Requirements)

- **Performance**: Waktu respon API backend < 500 ms.
- **Security**: SQL Injection prevention (Parameterized Queries), password ter-hash aman.
- **Usability**: Desain minimalis (Emerald Green), responsif (Mobile & Desktop), navigasi sidebar terstruktur.
- **Reliability**: Simpan data aman di Supabase Postgres Cloud.
