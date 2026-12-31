export const ROLES = ["SUPER_ADMIN", "ADMIN", "KASIR", "GUDANG"] as const;
export type Role = (typeof ROLES)[number];

export const STATUS_USER = ["active", "suspended"] as const;
export const STATUS_RESEP = ["Menunggu", "Disiapkan", "Diserahkan", "Dibatalkan"] as const;
export const STATUS_PENGADUAN = ["Masuk", "Ditangani", "Selesai"] as const;

export const ROLE_LABEL: Record<Role, string> = {
  SUPER_ADMIN: "Super Admin",
  ADMIN: "Admin",
  KASIR: "Kasir",
  GUDANG: "Gudang",
};

// Matriks akses: menu -> role yang boleh membuka
export const ACCESS_MATRIX: Record<string, Role[]> = {
  dashboard: ["SUPER_ADMIN", "ADMIN", "KASIR", "GUDANG"],
  obat: ["SUPER_ADMIN", "ADMIN", "GUDANG"],
  resep: ["SUPER_ADMIN", "ADMIN", "KASIR"],
  pengaduan: ["SUPER_ADMIN", "ADMIN"],
  kasir: ["SUPER_ADMIN", "KASIR"],
  "laporan/penjualan": ["SUPER_ADMIN", "ADMIN"],
  "laporan/persediaan": ["SUPER_ADMIN", "ADMIN", "GUDANG"],
  users: ["SUPER_ADMIN"],
  notifikasi: ["SUPER_ADMIN", "ADMIN", "GUDANG"],
  logs: ["SUPER_ADMIN"],
};

export function can(role: Role, menu: string): boolean {
  return ACCESS_MATRIX[menu]?.includes(role) ?? false;
}
