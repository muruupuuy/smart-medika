# Log Prompt Engineering — Smart Medika

Dokumentasi riwayat prompt terstruktur bertahap dari awal sampai perbaikan untuk membangun aplikasi Smart Medika.

---

## Prompt 1: Prompt Inisiasi Aplikasi (Tampilan, Dashboard & Navigasi)

### Instruksi Prompt:
> Buatkan rancangan layout dan konfigurasi Next.js 16+ (App Router) dengan Tailwind CSS v4, Sidebar, dan Topbar responsif. Desain didominasi warna hijau emerald (`#065f46`) dan putih. Menu navigasi berbahasa Indonesia: Dashboard, Data Obat, Transaksi Kasir, Resep Obat, Pengaduan, Pengaturan, User, dan Log Audit.

### Hasil/Evaluasi:
- Berhasil membuat file AppShell dan routing statis.
- Tampilan sidebar responsif dapat dilipat (collapsible) di layar mobile.

---

## Prompt 2: Pembuatan Database Schema & Helper Connection

### Instruksi Prompt:
> Susun file `db/01-schema.sql` untuk PostgreSQL Supabase. Sediakan tabel: `users` (id, username, email, nama_lengkap, password_hash, role, status), `obat` (id, kode, nama, kategori, harga_beli, harga_sell, stok, tanggal_ed), `resep` (id, nomor, pasien, dokter, status), `transaksi` (id, total, tanggal, kasir), `pengaduan` (id, aduan, status), dan `audit_logs` (audit log audit). Buat helper `src/lib/db.ts` menggunakan pool singleton yang mendukung SSL untuk Supabase Cloud.

### Hasil/Evaluasi:
- SQL Schema berhasil dibuat menggunakan UUID dan timestamp terstandarisasi.
- Db helper menggunakan conditional SSL untuk membedakan localhost dengan production.

---

## Prompt 3: Implementasi Autentikasi (Secure HTTP-Only Session Cookie)

### Instruksi Prompt:
> Buat sistem auth aman di Next.js menggunakan scrypt crypto untuk hashing password, dan simpan token session JWT di HTTP-Only cookie. Pasang `middleware.ts` untuk memproteksi routes berdasarkan daftar allowed roles di `02-matriks-role.md`.

### Hasil/Evaluasi:
- Login, session retrieval, dan logic cookie berhasil diamankan.
- Middleware memblokir role yang tidak diizinkan masuk ke rute khusus admin/gudang.

---

## Prompt 4: Modul Transaksi Atomik (Penjualan Kasir & Update Stok)

### Instruksi Prompt:
> Buatkan endpoint `POST /api/transaksi` yang memproses pembayaran obat. Pastikan transaksi berjalan atomik (menggunakan transaksi SQL BEGIN/COMMIT) sehingga stok obat dikurangi otomatis, dan jika stok tidak cukup, transaksi di-rollback serta kembalikan error. Tulis aktivitas ke tabel `audit_logs`.

### Hasil/Evaluasi:
- Transaksi atomik berjalan sukses mencegah race condition stok obat.
- Audit log otomatis mencatat aktivitas penjualan.

---

## Prompt 5: Notifikasi & Evaluasi Visual (Dashboard Statis)

### Instruksi Prompt:
> Buatkan dashboard analitis yang menghitung: (1) jumlah total obat, (2) obat dengan stok rendah (≤ 10), (3) obat mendekati kedaluwarsa (≤ 60 hari sebelum ED), (4) total nilai persediaan, (5) grafik tren penjualan. Gunakan alert box untuk obat berisiko tinggi.

### Hasil/Evaluasi:
- Notifikasi stok dan ED otomatis terhitung dari data riil PostgreSQL.
- Grafik dashboard disajikan interaktif dan modern.
