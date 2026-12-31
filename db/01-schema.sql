-- Enable extension untuk generate UUID & hash password
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ============================================
-- Tabel: users
-- ============================================
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    nama_lengkap VARCHAR(255) NOT NULL,
    password_hash TEXT NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'GUDANG' CHECK (role IN ('SUPER_ADMIN','ADMIN','KASIR','GUDANG')),
    status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active','suspended')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    last_login TIMESTAMP WITH TIME ZONE
);

-- ============================================
-- Tabel: obat (master data obat)
-- ============================================
CREATE TABLE obat (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    kode VARCHAR(50) UNIQUE NOT NULL,
    nama VARCHAR(255) NOT NULL,
    kategori VARCHAR(100),
    harga_beli INTEGER NOT NULL DEFAULT 0,
    harga_jual INTEGER NOT NULL DEFAULT 0,
    stok INTEGER NOT NULL DEFAULT 0,
    stok_minimum INTEGER NOT NULL DEFAULT 10,
    tanggal_ed DATE,
    created_by UUID REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- Tabel: resep (pelayanan resep simulasi)
-- ============================================
CREATE TABLE resep (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nomor_resep VARCHAR(100) UNIQUE NOT NULL,
    nama_pasien VARCHAR(255),
    nama_dokter VARCHAR(255),
    tanggal_resep DATE,
    status VARCHAR(30) NOT NULL DEFAULT 'Menunggu' CHECK (status IN ('Menunggu','Disiapkan','Diserahkan','Dibatalkan')),
    catatan TEXT,
    created_by UUID REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- Tabel: transaksi (penjualan kasir)
-- ============================================
CREATE TABLE transaksi (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nomor_transaksi VARCHAR(100) UNIQUE NOT NULL,
    tanggal TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    total INTEGER NOT NULL DEFAULT 0,
    kasir_id UUID REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- Tabel: transaksi_item (detail item transaksi)
-- ============================================
CREATE TABLE transaksi_item (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    transaksi_id UUID NOT NULL REFERENCES transaksi(id) ON DELETE CASCADE,
    obat_id UUID NOT NULL REFERENCES obat(id),
    jumlah INTEGER NOT NULL DEFAULT 1,
    harga_satuan INTEGER NOT NULL DEFAULT 0,
    subtotal INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- Tabel: pengaduan (keluhan pelayanan)
-- ============================================
CREATE TABLE pengaduan (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nama_pengadu VARCHAR(255),
    kategori VARCHAR(100),
    detail TEXT,
    status VARCHAR(30) NOT NULL DEFAULT 'Masuk' CHECK (status IN ('Masuk','Ditangani','Selesai')),
    tindak_lanjut TEXT,
    created_by UUID REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- Tabel: audit_logs
-- ============================================
CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    entity_type VARCHAR(100) NOT NULL,
    entity_id UUID,
    actor UUID REFERENCES users(id),
    action VARCHAR(30) NOT NULL CHECK (action IN ('CREATE','UPDATE','DELETE','LOGIN','LOGOUT')),
    keterangan TEXT,
    payload_sebelum JSONB,
    payload_sesudah JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- Tabel: app_settings
-- ============================================
CREATE TABLE app_settings (
    key VARCHAR(100) PRIMARY KEY,
    value JSONB NOT NULL DEFAULT '{}'::jsonb,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- Indexes
-- ============================================
CREATE INDEX idx_obat_kode ON obat(kode);
CREATE INDEX idx_obat_stok ON obat(stok);
CREATE INDEX idx_obat_tanggal_ed ON obat(tanggal_ed);
CREATE INDEX idx_resep_status ON resep(status);
CREATE INDEX idx_transaksi_tanggal ON transaksi(tanggal);
CREATE INDEX idx_transaksi_kasir ON transaksi(kasir_id);
CREATE INDEX idx_pengaduan_status ON pengaduan(status);
CREATE INDEX idx_audit_entity ON audit_logs(entity_type, entity_id);
CREATE INDEX idx_audit_created_at ON audit_logs(created_at);
