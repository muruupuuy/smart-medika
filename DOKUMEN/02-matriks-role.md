# Matriks Akses Role — Smart Medika

Berikut adalah peta pembagian hak akses (otorisasi) untuk setiap peran (role) pengguna dalam modul-modul sistem Smart Medika.

| Modul | Super Admin | Admin | Kasir | Gudang |
| :--- | :---: | :---: | :---: | :---: |
| **Login / Logout** | ✅ | ✅ | ✅ | ✅ |
| **Dashboard Statistik** | ✅ (Semua) | ✅ (Semua) | ✅ (Penjualan saja) | ✅ (Stok saja) |
| **Master Obat** | ✅ (Penuh) | ✅ (CRUD) | 👁️ (Hanya Lihat) | ✅ (CRUD) |
| **Pelayanan Resep** | ✅ (Penuh) | ✅ (CRUD) | ✅ (Ubah Status) | 👁️ (Hanya Lihat) |
| **Transaksi Kasir** | ✅ (Penuh) | ✅ (CRUD) | ✅ (Penuh) | ❌ |
| **Pengaduan Pelayanan** | ✅ (Penuh) | ✅ (CRUD) | ✅ (Tambah baru) | ❌ |
| **Laporan Penjualan** | ✅ (Penuh) | ✅ (Penuh) | ❌ | ❌ |
| **Laporan Persediaan** | ✅ (Penuh) | ✅ (Penuh) | ❌ | ✅ (Penuh) |
| **Notifikasi Stok/ED**| ✅ | ✅ | ✅ | ✅ |
| **Manajemen User** | ✅ (Penuh) | ❌ | ❌ | ❌ |
| **Audit Logs** | ✅ (Penuh) | ❌ | ❌ | ❌ |
| **Pengaturan Sistem** | ✅ (Penuh) | ❌ | ❌ | ❌ |

## Keterangan Aksi:
- **✅ (Penuh)**: Dapat melakukan Tambah (Create), Lihat (Read), Ubah (Update), Hapus (Delete).
- **✅ (CRUD)**: Dapat melakukan Create, Read, Update, Delete data non-sistem.
- **👁️ (Hanya Lihat)**: Hanya dapat melihat data, mencari, dan mem-filter tanpa izin mengubah atau menghapus.
- **❌**: Tidak dapat mengakses menu atau API route terkait modul tersebut.
- **Dilarang Hapus data obat/transaksi** selain oleh **Super Admin** demi menjaga integritas data audit apotek.
