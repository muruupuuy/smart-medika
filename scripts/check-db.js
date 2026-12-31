// Cek koneksi database + daftar tabel
// Jalankan: node --env-file=.env.local scripts/check-db.js
const { Client } = require("pg");

async function main() {
  if (!process.env.DATABASE_URL) {
    console.error("GAGAL: DATABASE_URL belum diisi di .env.local");
    process.exit(1);
  }
  const client = new Client({ connectionString: process.env.DATABASE_URL, ssl: { rejectUnauthorized: false } });
  await client.connect();
  const { rows } = await client.query(
    "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' ORDER BY table_name"
  );
  const tables = rows.map((r) => r.table_name);
  console.log("Koneksi OK.");
  console.log("Tabel (" + tables.length + "):", tables.join(", ") || "(belum ada)");
  await client.end();
}

main().catch((e) => {
  console.error("GAGAL:", e.message);
  process.exit(1);
});
