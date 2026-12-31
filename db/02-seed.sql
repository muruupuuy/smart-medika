-- Seed default Super Admin
-- Password default: admin123 (harus segera diganti setelah login pertama)
INSERT INTO users (username, email, nama_lengkap, password_hash, role, status)
VALUES (
    'superadmin',
    'superadmin@medika.id',
    'Super Administrator',
    crypt('admin123', gen_salt('bf')),
    'SUPER_ADMIN',
    'active'
) ON CONFLICT (username) DO NOTHING;

-- Seed data obat dummy (5 obat simulasi)
INSERT INTO obat (kode, nama, kategori, harga_beli, harga_jual, stok, stok_minimum, tanggal_ed, created_by)
SELECT 
    v.kode, v.nama, v.kategori, v.harga_beli, v.harga_jual, v.stok, v.stok_minimum, v.tanggal_ed, u.id
FROM (VALUES
    ('OBT-001', 'Paracetamol 500mg', 'Obat Bebas', 3000, 5000, 25, 10, '2027-06-15'::date),
    ('OBT-002', 'Amoxicillin 500mg', 'Obat Keras', 8000, 12000, 8, 10, '2027-03-10'::date),
    ('OBT-003', 'Obat Batuk Sirup', 'Obat Bebas', 15000, 22000, 15, 10, '2026-02-01'::date),
    ('OBT-004', 'Vitamin C 500mg', 'Suplemen', 5000, 8000, 100, 10, '2028-12-31'::date),
    ('OBT-005', 'Antasida Tablet', 'Obat Bebas', 4000, 6500, 3, 10, '2026-01-10'::date)
) AS v(kode, nama, kategori, harga_beli, harga_jual, stok, stok_minimum, tanggal_ed)
CROSS JOIN (SELECT id FROM users WHERE username = 'superadmin' LIMIT 1) u
ON CONFLICT (kode) DO NOTHING;

-- Default app settings
INSERT INTO app_settings (key, value) VALUES 
('app_name', '"Smart Medika"'),
('app_description', '"Sistem Manajemen Apotek Terpadu"')
ON CONFLICT (key) DO NOTHING;
